
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/user_mediumname.dart';
import 'package:degesh/data/models/prescription.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';

class UserPrescription extends StatefulWidget {
  final Prescription prescription;
  const UserPrescription({super.key,required this.prescription});

  @override
  State<UserPrescription> createState() => _UserPrescriptionState(prescription);
}

class _UserPrescriptionState extends State<UserPrescription> {
 
 Prescription? prescription;
 _UserPrescriptionState(this.prescription);
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: MediumText(text: "Prescription Details"),
        centerTitle: true,
      
      ),

      body:SafeArea(
        child:ListView(
          children: [
            ThemeHelper().gap(context,0.005),
            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MediumText(text: "Author :"),
                  UserMediumName(id: prescription!.author),

                  const SizedBox(height:5.0),

                  MediumText(text: "Practioner's Name : ${prescription!.name}"),
                  MediumText(text: "Clinic/Health Organization : ${prescription!.clinic}"),

                  const SizedBox(height:5.0),

                  MediumText(text: "Date: ${prescription!.date}"),
                  MediumText(text: "Time : ${prescription!.time}")
                ],
              ),
            ),
            ThemeHelper().gap(context, 0.005),

            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              child: StreamBuilder(
                stream:FirebaseFirestore.instance.collection("prescription_steps").where("prescription_id",isEqualTo: prescription!.id).snapshots(),
                builder:(context,AsyncSnapshot<QuerySnapshot>steps){
                  if(steps.hasData){
                    if(steps.data!.docs.isEmpty){
                      return const SizedBox();
                    }else{
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                         MediumText(text: "Prescription :"),
                         const SizedBox(height:10.0),

                         Column(
                          children: steps.data!.docs.map((step){
                            return Container(
                              margin: EdgeInsets.only(bottom:10.0),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: SmallText(text: "Step : ${step["step"]} ${step["prescription"]}"),
                                  )
                                ],
                              ),
                            );
                          }).toList(),
                         )
                        ],
                      );
                    }
                  }else{
                    return const SizedBox();
                  }
                }
              ),
            )
          ],
        )
      )
    );
  }
}