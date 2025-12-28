
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/presentation/user/dashboard/components/user_menu.dart';
import 'package:degesh/presentation/user/documents/pages/test_records.dart';
import 'package:degesh/presentation/user/documents/pages/treatment_plans.dart';
import 'package:degesh/presentation/user/documents/pages/user_medical_records.dart';
import 'package:degesh/presentation/user/documents/pages/user_prescriptions.dart';
import 'package:degesh/presentation/user/records/pages/user_allergies.dart';
import 'package:degesh/presentation/user/records/pages/user_medical_conditions.dart';
import 'package:degesh/presentation/user/records/pages/user_medical_details.dart';
import 'package:degesh/presentation/user/records/pages/user_sensitive_medical_details.dart';
import 'package:flutter/material.dart';


class MedicalInformationHome extends StatelessWidget {
  const MedicalInformationHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: const MediumText(text:"Your Medical Information"),
        centerTitle: true,
     
      ),

      drawer: const UserMenu(hiddenRoute: "medical information"),

      body:SafeArea(
        child: Container(
          padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03),
          child: Column(
            children: [
              ThemeHelper().gap(context, 0.01),


                GestureDetector(
                onTap:(){
                  Navigator.push(context,MaterialPageRoute(builder:(context) => const UserAllergies()));
                },
                child: Container(
                  decoration:ThemeHelper().containerDecoration2(),
                  padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        child: Image(image:AssetImage(AppImages.allergyIcon))
                      ),
                      const SizedBox(width:20.0),
                      const MediumText(text: "Allergies")
                    ],
                  ),
                ),
              ),

              ThemeHelper().gap(context, 0.015),


                GestureDetector(
                onTap:(){
                 Navigator.push(context,MaterialPageRoute(builder:(context) => const UserMedicalDetails()));
                },
                child: Container(
                  decoration:ThemeHelper().containerDecoration2(),
                  padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        child:Image(image:AssetImage(AppImages.medicalDetailsIcon)),
                      ),
                      const SizedBox(width:20.0),
                      const MediumText(text: "Medical Details")
                    ],
                  ),
                ),
              ),

              ThemeHelper().gap(context, 0.015),


                  GestureDetector(
                onTap:(){
                 Navigator.push(context,MaterialPageRoute(builder:(context) => const UserSensitiveMedicalDetails()));
                },
                child: Container(
                  decoration:ThemeHelper().containerDecoration2(),
                  padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        child:Image(image:AssetImage(AppImages.advancedMedicalDetailsIcon)),
                      ),
                      const SizedBox(width:20.0),
                      const MediumText(text: "Advanced Medical Details")
                    ],
                  ),
                ),
              ),

              ThemeHelper().gap(context, 0.015),



                GestureDetector(
                onTap:(){
                 Navigator.push(context,MaterialPageRoute(builder:(context) => const UserMedicalConditions()));
                },
                child: Container(
                  decoration:ThemeHelper().containerDecoration2(),
                  padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                         child: Image(image:AssetImage(AppImages.medicalConditionsIcon)),
                      ),
                      const SizedBox(width:20.0),
                      const MediumText(text: "Medical Conditions")
                    ],
                  ),
                ),
              ),

              ThemeHelper().gap(context, 0.015),





              GestureDetector(
                onTap:(){
                 Navigator.push(context,MaterialPageRoute(builder:(context) => const UserMedicalRecords()));
                },
                child: Container(
                  decoration:ThemeHelper().containerDecoration2(),
                  padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        child: Image(image:AssetImage(AppImages.medicalRecordsIcon)),
                      ),
                      const SizedBox(width:20.0),
                      const MediumText(text: "Medical Records")
                    ],
                  ),
                ),
              ),

              ThemeHelper().gap(context, 0.015),

                GestureDetector(
                onTap:(){
                 Navigator.push(context,MaterialPageRoute(builder:(context) => const UserTestRecords()));
                },
                child: Container(
                  decoration:ThemeHelper().containerDecoration2(),
                  padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                       child: Image(image:AssetImage(AppImages.testResultsIcon)),
                      ),
                      const SizedBox(width:20.0),
                      const MediumText(text: "Medical Test Results")
                    ],
                  ),
                ),
              ),

              ThemeHelper().gap(context,0.015),
               GestureDetector(
                onTap:(){
                 Navigator.push(context,MaterialPageRoute(builder:(context) => const TreatmentPlans()));
                },
                child: Container(
                  decoration:ThemeHelper().containerDecoration2(),
                  padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                         child: Image(image:AssetImage(AppImages.treatmentPlansIcon)),
                      ),
                      const SizedBox(width:20.0),
                      const MediumText(text: "Treatment Plans")
                    ],
                  ),
                ),
              ),

              
              ThemeHelper().gap(context,0.015),
               GestureDetector(
                onTap:(){
                Navigator.push(context,MaterialPageRoute(builder:(context) => const Prescriptions()));
                },
                child: Container(
                  decoration:ThemeHelper().containerDecoration2(),
                  padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        child: Image(image:AssetImage(AppImages.prescriptionIcon)),
                      ),
                      const SizedBox(width:20.0),
                      const MediumText(text: "Prescriptions")
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      )
    );
  }
}