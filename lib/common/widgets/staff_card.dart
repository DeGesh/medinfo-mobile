import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/presentation/general/serviceproviders/pages/staff_details.dart';
import 'package:flutter/material.dart';


class StaffCard extends StatefulWidget {
  final Staff staff;
  final AppUser staffUser;
  const StaffCard({super.key,required this.staff,required this.staffUser});

  @override
  State<StaffCard> createState() => _StaffCardState(staff,this.staffUser);
}

class _StaffCardState extends State<StaffCard> {
  Staff? staff;
  AppUser? staffUser;
  _StaffCardState(this.staff,this.staffUser);

  


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
                onTap:(){
                  //print(data["phone"]);
                 Navigator.push(context,MaterialPageRoute(builder:(context) => StaffDetails(staff:staff!,staffUserDetails:staffUser!)));
                },
                child: Container(
                  decoration:ThemeHelper().containerDecoration(),
                  margin: EdgeInsets.symmetric(vertical: 2.5),
                  child: ListTile(
                    leading: Container(
                      width:MediaQuery.of(context).size.width * 0.2,
                      child:staffUser!.image == "no image" ? Container(
                           decoration: BoxDecoration(
                              shape:BoxShape.circle,
                              border:Border.all(color:Constants().primaryBackground,width: 2.0)
                           
                            ),
                        child: const CircleAvatar(
                           radius: 25.0,
                          child: Icon(Icons.person),),
                      ) : CachedNetworkImage(
                        imageUrl: staffUser!.image,
                        imageBuilder: (context,staffImage){
                          return Container(
                            decoration: BoxDecoration(
                              shape:BoxShape.circle,
                              border:Border.all(color:Constants().primaryBackground,width: 2.0)
                           
                            ),
                            child: CircleAvatar(
                              backgroundImage: staffImage,
                              radius: 25.0,
                            ),
                          );
                        },
                      ),
                    ),
                
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MediumText(text: staffUser!.name.toUpperCase()),
                        Row(
                          children: [
                            Icon(Icons.star,color:Colors.orange,size:18.0),
                            const SizedBox(width:5.0),
                            MediumText(text: staff!.rating.toString())
                          ],
                        ),
                      ],
                    ),
                
                    subtitle: Row(
                      children: [
                        Expanded(child: SmallText(text: staff!.specialization + "(${staff!.reviews} reviews)")),
                      ],
                    ),
                  ),
                ),
              );
  }
}