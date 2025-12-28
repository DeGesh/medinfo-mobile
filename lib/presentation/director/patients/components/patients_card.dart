import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/patients.dart';
import 'package:degesh/presentation/director/patients/pages/organization_patient.dart';

import 'package:flutter/material.dart';


class PatientsCard extends StatefulWidget {
  final Patients patient;
  final AppUser user;
  const PatientsCard({super.key,required this.patient,required this.user});

  @override
  State<PatientsCard> createState() => _PatientsCardState(patient,user);
}

class _PatientsCardState extends State<PatientsCard> {
  Patients? patient;
  AppUser? user;
  _PatientsCardState(this.patient,this.user);

  @override
  void initState(){
    super.initState();
  
  }


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
                  onTap:(){
                    Navigator.push(context,MaterialPageRoute(builder:(context) => OrganizationPatient(patient: widget.patient)));
                  },
                  child: Container(
                    margin:const EdgeInsets.symmetric(vertical: 5.0),
                    decoration: ThemeHelper().containerDecoration(),
                    padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
                    child: ListTile(
                      leading:SizedBox(
                        width:MediaQuery.of(context).size.width * 0.2,
                        child: CachedNetworkImage(
                          imageUrl:  user!.image,
                          imageBuilder: (context,patientImage){
                            return Container(
                              width:MediaQuery.of(context).size.width * 0.35,
                              height: MediaQuery.of(context).size.height * 0.15,
                              decoration: BoxDecoration(
                                borderRadius:BorderRadius.circular(12.0),
                                image:DecorationImage(image:patientImage,fit:BoxFit.cover)
                              ),
                            );
                          },
                        ),
                      ),
                      title: Column(
                        children: [
                          MediumText(text: "${user!.title} ${user!.name}"),
                          MediumText(text: user!.country),
                          SmallText(text: patient!.name),
                        ],
                      )
                      
                      
                      
                    

                      
                    ),
                  ),
                );
  }
}