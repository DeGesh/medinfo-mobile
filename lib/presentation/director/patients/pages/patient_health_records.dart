
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/bigtext.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/user_mediumname.dart';
import 'package:degesh/data/models/medical_records.dart';
import 'package:degesh/data/models/patients.dart';
import 'package:degesh/presentation/director/patients/blocs/director_patient_data_bloc.dart';
import 'package:degesh/presentation/director/patients/states/director_patient_data_states.dart';
import 'package:degesh/presentation/user/documents/pages/user_medical_record.dart';
import 'package:degesh/presentation/user/documents/pages/user_prescription.dart';
import 'package:degesh/presentation/user/documents/pages/user_test_result.dart';
import 'package:degesh/presentation/user/documents/pages/user_treatment_plan.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PatientHealthRecords extends StatefulWidget {
  final Patients patient;
  const PatientHealthRecords({super.key,required this.patient});

  @override
  State<PatientHealthRecords> createState() => _PatientHealthRecordsState(patient);
}

class _PatientHealthRecordsState extends State<PatientHealthRecords> {
   Patients? patient;
   _PatientHealthRecordsState(this.patient);



   @override
   void initState() {
    super.initState();
    context.read<DirectorPatientDataBloc>().getHealthRecords(patient!.userId);
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: MediumText(text: patient!.name.toUpperCase() + " Records"),
      ),

      body:BlocBuilder<DirectorPatientDataBloc,DirectorPatientDataStates>(
        builder:(context,state){
          if(state is GettingHealthRecords){
            return ThemeHelper().pageLoader();
          }else if(state is GetHealthRecordsError){
            return ErrorPage(message: state.message);
          }else if(state is GetHealthRecordsSuccess){
            return SafeArea(
        child:ListView(
          children: [
            ThemeHelper().gap(context, 0.01),
            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
              child: const BigText(text: "User Health Data"),
            ),

            ThemeHelper().gap(context, 0.01),
            state.medicalDetails.bloodGroup == "" ? const Center(
              child: SmallText(text: "user has not added his health details"),
            ) :  Column(
          children: [
            
            Container(
              decoration:ThemeHelper().containerDecoration(),
              padding:ThemeHelper().widgetPadding(horizontal:15.0,vertical:10.0),
              child: Row(
                mainAxisAlignment:MainAxisAlignment.spaceBetween,
                children: [
                  const MediumText(text: "Height"),
                  Row(
                    children: [
                      MediumText(text: state.medicalDetails.height.toString()),
                     
                    ],
                  )
                ],
              ),
            ),

          

            Container(
              decoration:ThemeHelper().containerDecoration(),
              padding:ThemeHelper().widgetPadding(horizontal:15.0,vertical:10.0),
              child: Row(
                mainAxisAlignment:MainAxisAlignment.spaceBetween,
                children: [
                  const MediumText(text: "Blood Group"),
                  Row(
                    children: [
                      MediumText(text:state.medicalDetails.bloodGroup),
                     
                    ],
                  )
                ],
              ),
            ),

              ThemeHelper().gap(context, 0.01),

            Container(
              decoration:ThemeHelper().containerDecoration(),
              padding:ThemeHelper().widgetPadding(horizontal:15.0,vertical:10.0),
              child: Row(
                mainAxisAlignment:MainAxisAlignment.spaceBetween,
                children: [
                  const MediumText(text: "Genotype"),
                  Row(
                    children: [
                      MediumText(text: state.medicalDetails.genotype),
                    
                    ],
                  )
                ],
              ),
            ),

              ],
            ),



              ThemeHelper().gap(context, 0.01),

          state.lastWeight.value == 0.0 ? const SizedBox() :  Container(
              decoration:ThemeHelper().containerDecoration(),
              padding:ThemeHelper().widgetPadding(horizontal:15.0,vertical:10.0),
              child: Row(
                mainAxisAlignment:MainAxisAlignment.spaceBetween,
                children: [
                  const MediumText(text: "Weight"),
                  Row(
                    children: [
                      MediumText(text:state.lastWeight.value.toString()),
                    
                    ],
                  )
                ],
              ),
            ),

            ThemeHelper().gap(context, 0.01),

           state.lastTemperature.value == 0.0 ? const SizedBox(): Container(
              decoration:ThemeHelper().containerDecoration(),
              padding:ThemeHelper().widgetPadding(horizontal:15.0,vertical:10.0),
              child: Row(
                mainAxisAlignment:MainAxisAlignment.spaceBetween,
                children: [
                  const MediumText(text: "Temperature"),
                  Row(
                    children: [
                      MediumText(text:state.lastTemperature.value.toString()),
                     
                    ],
                  )
                ],
              ),
            ),

            ThemeHelper().gap(context, 0.01),

           state.lastBloodPressure.value == 0.0 ? const SizedBox() : Container(
              decoration:ThemeHelper().containerDecoration(),
              padding:ThemeHelper().widgetPadding(horizontal:15.0,vertical:10.0),
              child: Row(
                mainAxisAlignment:MainAxisAlignment.spaceBetween,
                children: [
                  const MediumText(text: "Blood Pressure"),
                  Row(
                    children: [
                      MediumText(text: state.lastBloodPressure.value.toString()),
                     
                    ],
                  )
                ],
              ),
            ),

              ThemeHelper().gap(context, 0.01),

           state.lastSugarLevel.value == 0.0 ? const SizedBox() : Container(
              decoration:ThemeHelper().containerDecoration(),
              padding:ThemeHelper().widgetPadding(horizontal:15.0,vertical:10.0),
              child: Row(
                mainAxisAlignment:MainAxisAlignment.spaceBetween,
                children: [
                  const MediumText(text: "Sugar Level"),
                  Row(
                    children: [
                      MediumText(text:state.lastSugarLevel.value.toString()),
                     
                    ],
                  )
                ],
              ),
            ),

              ThemeHelper().gap(context, 0.01),










            ThemeHelper().gap(context, 0.02),

            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding:ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
              child: const BigText(text: 'Medical Conditions'),
            ),
            ThemeHelper().gap(context, 0.01),

            state.conditions.isEmpty ? const Center(
              child: SmallText(text: "User has no underlying medical condition"),
            ) : Column(
              children: state.conditions.map((data){
                return Container(
                                  margin:const EdgeInsets.only(bottom:10.0),
                                  decoration: ThemeHelper().containerDecoration(),
                                  padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 5.0),
                                  child: ListTile(
                                    title: Row(
                                      children: [
                                        Expanded(child: MediumText(text: data.condition.toUpperCase())),
                                      ],
                                    ),

                                   
                                  ),
                                );
              }).toList(),
            ),


            ThemeHelper().gap(context, 0.02),
            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
              child: const BigText(text: "Allergies"),
            ),

            ThemeHelper().gap(context,0.01),

           state.allergies.isEmpty ? const Center(
            child: SmallText(text: "No allergy record"),
           ) : Column(
            children: state.allergies.map((data){
              return Container(
                    margin:const EdgeInsets.only(bottom: 5.0,top:5.0),
                    decoration: ThemeHelper().containerDecoration(),
                    padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MediumText(text: data.allergy.toUpperCase()),
                    
                      ],
                    ),
                  );
            }).toList(),
           ),


           ThemeHelper().gap(context,0.02),

           Container(
            decoration:ThemeHelper().containerDecoration(),
            padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
            child: const Row(
              children: [
                BigText(text: "Medical Records")
              ],
            ),
           ),

            state.medicalRecords.isEmpty ? ErrorPage(message: "user has no medical record") : 
             Column(
                     children: state.medicalRecords.map((record){
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03,vertical: 8.0 ),
                        decoration: ThemeHelper().containerDecoration2(),
                        padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 10.0),
                        child: ListTile(
                          leading: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              color:Constants().primaryBackground,
                              shape:BoxShape.circle,
                            ),
                            child: const Icon(Icons.document_scanner_sharp,color:Color(0xFFFFFFFF)),
                          ),
                          title: MediumText(text: record.name.toUpperCase()),
                          subtitle: SmallText(text: record.clinic),
                          trailing: SizedBox(
                            width :MediaQuery.of(context).size.width * 0.3,
                            child: Row(
                             children: [
                               IconButton(onPressed: (){
                                Navigator.push(context,MaterialPageRoute(builder:(context) => UserMedicalRecord(record:record,documentType: "Medical Record",)));
                               },icon: const Icon(Icons.visibility)),
          
                               
                             ],
                            ),
                          ),
                        ),
                      );
                     }).toList(),
                    ), 
            ThemeHelper().gap(context,0.02),


            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding:ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              child: const Row(
                children: [
                  BigText(text: "Test Results")
                ],
              ),
            ),
             state.testResults.isEmpty ? ErrorPage(message: "user has no test result record") : 
             Column(
                     children: state.testResults.map((record){
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03,vertical: 8.0 ),
                        decoration: ThemeHelper().containerDecoration2(),
                        padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 10.0),
                        child: ListTile(
                          leading: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              color:Constants().primaryBackground,
                              shape:BoxShape.circle,
                            ),
                            child: const Icon(Icons.document_scanner_sharp,color:Color(0xFFFFFFFF)),
                          ),
                          title: MediumText(text: record.name.toUpperCase()),
                          subtitle: SmallText(text: record.clinic),
                          trailing: SizedBox(
                            width :MediaQuery.of(context).size.width * 0.3,
                            child: Row(
                             children: [
                               IconButton(onPressed: (){
                               Navigator.push(context,MaterialPageRoute(builder:(context) => UserTestResult(record:record,documentType: "Test Result",)));
                               },icon: const Icon(Icons.visibility)),
          
                               
                             ],
                            ),
                          ),
                        ),
                      );
                     }).toList(),
                    ),

            ThemeHelper().gap(context, 0.02),
            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              child: const Row(
                children: [
                  BigText(text: "Treatment Plans")
                ],
              ),
            ),

             state.treatmentPlans.isEmpty ? ErrorPage(message: "user has no treatment plans record") :
             Column(
                     children: state.treatmentPlans.map((record){
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03,vertical: 8.0 ),
                        decoration: ThemeHelper().containerDecoration2(),
                        padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 10.0),
                        child: ListTile(
                          leading: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              color:Constants().primaryBackground,
                              shape:BoxShape.circle,
                            ),
                            child: const Icon(Icons.document_scanner_sharp,color:Color(0xFFFFFFFF)),
                          ),
                          title: MediumText(text: record.name.toUpperCase()),
                          subtitle: SmallText(text: record.clinic),
                          trailing: SizedBox(
                            width :MediaQuery.of(context).size.width * 0.3,
                            child: Row(
                             children: [
                               IconButton(onPressed: (){
                             Navigator.push(context,MaterialPageRoute(builder:(context) => UserTreatmentPlan(record:record,documentType: "Treatment Plan",)));
                               },icon: const Icon(Icons.visibility)),
          
                               
                             ],
                            ),
                          ),
                        ),
                      );
                     }).toList(),
                    ),

            ThemeHelper().gap(context, 0.02),

            Container(
              decoration:ThemeHelper().containerDecoration(),
              padding:ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              child: Row(
                children: [
                  BigText(text: "Prescriptions")
                ],
              ),
            ),

            state.prescriptions.isEmpty ? ErrorPage(message: "user has no prescription record") :
            Column(
                      children: state.prescriptions.map((prescription){
                        return Container(
                         
                          margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03,vertical: 8.0 ),
                          decoration: ThemeHelper().containerDecoration2(),
                          padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                          child: Row(
                           
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                   MediumText(text: "created by:"),
                                   UserMediumName(id: prescription.author),
                              
                                   const SizedBox(height:5.0),
                              
                                   MediumText(text : "Date: ${prescription.date}" ),
                                   MediumText(text: "Time : ${prescription.time}")
                                ],
                              ),

                              const SizedBox(width:50.0),

                              Row(
                                children: [
                                  IconButton(onPressed: (){
                                 Navigator.push(context,MaterialPageRoute(builder:(context) => UserPrescription(prescription: prescription)));
                                  }, icon: Icon(Icons.visibility)),

                              
                                ],
                              )
                            ],
                          ),
                        );
                      }).toList(),
                    )
            

          ]
      )
      );
          }else{
            return const SizedBox();
          }
        }
      )

    );
  }
}