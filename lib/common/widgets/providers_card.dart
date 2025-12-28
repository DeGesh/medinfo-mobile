import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/presentation/general/serviceproviders/pages/provider.dart';
import 'package:flutter/material.dart';

class ProvidersCard extends StatelessWidget {
  final Organization provider;
  const ProvidersCard({super.key,required this.provider});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
                onTap:(){
                  Navigator.push(context,MaterialPageRoute(builder: (context) => Hospital(hospital:provider)));
                },
                child: Container(
                  decoration: ThemeHelper().containerDecoration2(),
                  padding: ThemeHelper().widgetPadding(horizontal: 10.0, vertical: 10.0),
                  margin: const EdgeInsets.only(bottom:5.0),
                  child: ListTile(
                    leading: Container(
                      decoration: BoxDecoration(
                        shape:BoxShape.circle,
                        border:Border.all(color:Constants().primaryBackground,width:2),
                        
                      ),
                      width:MediaQuery.of(context).size.width * 0.2,
                      child: CachedNetworkImage(
                        imageUrl: provider.logo,
                        imageBuilder: (context,hospitalImage){
                          return CircleAvatar(
                            radius:30.0,
                            backgroundImage: hospitalImage,
                          );
                        },
                        ),
                    ),
                
                    title: MediumText(text: "${provider.name}"),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MediumText(text: "${provider.country}"),
                         MediumText(text: "${provider.state}"),
                          MediumText(text: "${provider.city}"),
                           SmallText(text: "${provider.address}"),
                           MediumText(text: "Specialization : ${provider.specialization}"),
                        
                      ],
                    ),
                
                  ),
                ),
              );
  }
}