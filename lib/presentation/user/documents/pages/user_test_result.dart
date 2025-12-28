
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/pdf_viewer.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/user_mediumname.dart';
import 'package:degesh/data/models/medical_records.dart';
import 'package:degesh/data/models/test_result.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';

class UserTestResult extends StatefulWidget {
  final TestResult record;
  final String documentType;
  const UserTestResult({super.key,required this.record,required this.documentType});

  @override
  State<UserTestResult> createState() => _UserTestResultState(record,documentType);
}

class _UserTestResultState extends State<UserTestResult> {
  TestResult? record;
  String? documentType;
  _UserTestResultState(this.record,this.documentType);
  


 
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: Row(
          children: [
            UserMediumName(id: record!.userId),
           MediumText(text: " $documentType")
          ],
        ),
        centerTitle: true,
      ),
      body:SafeArea(
        child: ListView(
          children: [
            ThemeHelper().gap(context, 0.01),
            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MediumText(text: "Record type: $documentType"),
                  const MediumText(text: "Clinic/Health Organization : "),
                  Row(
                    children: [
                      Expanded(child: MediumText(text: "${record!.clinic}"),)
                    ],
                  ),

                  const SizedBox(height:10.0),

                  documentType == "Test Result" ? const MediumText(text: "Test Name :") : SizedBox(
                    child: documentType == "Medical Record" ? const MediumText(text: "Record Name:")  : const MediumText(text: "Health Professional :")
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: MediumText(text: "${record!.name}"),
                      )
                    ],
                  ),

                  const SizedBox(height:10.0),
                  MediumText(text: "Creator"),
                  UserMediumName(id: record!.author),

                  const SizedBox(height:10.0),
                  MediumText(text: "Date"),
                  MediumText(text: record!.date),

                  const SizedBox(height:10.0),
                  MediumText(text: "Time"),
                  MediumText(text: record!.time)
                ],
              ),

            ),

            documentType != "Treatment Plan" ? const SizedBox() : ThemeHelper().gap(context, 0.005),

            documentType != "Treatment Plan" ? const SizedBox() : Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MediumText(text: "Plan Steps :"),
                  StreamBuilder(
                    stream:FirebaseFirestore.instance.collection("treatment_plan_steps").where("plan_id",isEqualTo:record!.id).snapshots(),
                     builder:(context,AsyncSnapshot<QuerySnapshot>steps){
                      if(steps.hasData){
                        return Column(
                          children: steps.data!.docs.map((step){
                            return Row(
                              children: [
                                Expanded(
                                  child: SmallText(text:"step ${step["step"]} : ${step["plan"]}"),
                                )
                              ],
                            );
                          }).toList(),
                        );
                      }else{
                        return const SizedBox();
                      }
                     }
                  )
                ],
              ),
            ),

            ThemeHelper().gap(context,0.015),

            record!.note != "" ? Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                documentType == "Test Result" ?  const  MediumText(text:"Test Result") : SizedBox(
                  child: documentType == "Medical Record" ? MediumText(text:"Content") : MediumText(text: "Additional Note"),
                ),
                  Row(
                    children: [
                      Expanded(
                        child:SmallText(text: "${record!.note}"),
                      )
                    ],
                  )
                ],
              ),
            ) : const SizedBox(),

            record!.documentUrl != "" ? Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              child: Row(
                children: [
                  SizedBox(
                    width:MediaQuery.of(context).size.width * 0.5,
                    child: GestureDetector(
                      onTap:(){
                         Navigator.push(context,MaterialPageRoute(builder:(context) => PdfDisplay(url: record!.documentUrl)));
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0,vertical: 5.0),
                        decoration: BoxDecoration(
                          color:const Color(0xFFFFFFFF),
                          borderRadius:BorderRadius.circular(8.0),
                          border:Border.all(color:Constants().primaryBackground)
                        ),
                        child: Text("View Document",style:TextStyle(color:Constants().primaryBackground,fontWeight:FontWeight.bold,fontFamily:Constants().font)),
                      ),
                    ),
                  )
                ],
              ),
            ) : const SizedBox(),
            
          ],
        ),
      )
    );
  }
}