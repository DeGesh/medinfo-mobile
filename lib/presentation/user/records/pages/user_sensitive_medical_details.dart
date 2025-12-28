
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/presentation/user/records/pages/medical_information_home.dart';
import 'package:degesh/presentation/user/records/pages/user_bloood_pressure.dart';
import 'package:degesh/presentation/user/records/pages/user_sugar_level.dart';
import 'package:degesh/presentation/user/records/pages/user_temperature.dart';
import 'package:degesh/presentation/user/records/pages/user_weight.dart';
import 'package:flutter/material.dart';


class UserSensitiveMedicalDetails extends StatelessWidget {
  const UserSensitiveMedicalDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          leading: IconButton(onPressed: (){
          Navigator.push(context,MaterialPageRoute(builder:(context) => MedicalInformationHome()));
        }, icon: Icon(Icons.arrow_back)),
        title: MediumText(text: "Advanced Medical Details"),
        centerTitle: true,
      ),

      body:SafeArea(
        child: Container(
           padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03),
          child: Column(
            children: [
                 ThemeHelper().gap(context, 0.01),
                  GestureDetector(
                  onTap:(){
                   Navigator.push(context,MaterialPageRoute(builder:(context) => const UserWeight()));
                  },
                  child: Container(
                    decoration:ThemeHelper().containerDecoration2(),
                    padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                    child: Row(
                      children: [
                        CircleAvatar(
                          child:Image(image:AssetImage(AppImages.weightIcon)),
                        ),
                        const SizedBox(width:20.0),
                        const MediumText(text: "Weight")
                      ],
                    ),
                  ),
                ),
             
                ThemeHelper().gap(context, 0.01),
          
                
                GestureDetector(
                  onTap:(){
                   Navigator.push(context,MaterialPageRoute(builder:(context) => const UserTemperature()));
                  },
                  child: Container(
                    decoration:ThemeHelper().containerDecoration2(),
                    padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                    child: Row(
                      children: [
                        CircleAvatar(
                          child:Image(image:AssetImage(AppImages.temperatureIcon)),
                        ),
                        const SizedBox(width:20.0),
                        const MediumText(text: "Temperature")
                      ],
                    ),
                  ),
                ),
             
                ThemeHelper().gap(context, 0.01),
          
          
          
                
                GestureDetector(
                  onTap:(){
                   Navigator.push(context,MaterialPageRoute(builder:(context) => const UserBloodPressure()));
                  },
                  child: Container(
                    decoration:ThemeHelper().containerDecoration2(),
                    padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                    child: Row(
                      children: [
                        CircleAvatar(
                          child:Image(image:AssetImage(AppImages.bloodPressureIcon)),
                        ),
                        const SizedBox(width:20.0),
                        const MediumText(text: "Blood Pressure")
                      ],
                    ),
                  ),
                ),
             
                  ThemeHelper().gap(context, 0.01),
          
                  
             
                 GestureDetector(
                  onTap:(){
                   Navigator.push(context,MaterialPageRoute(builder:(context) => const UserSugarLevel()));
                  },
                  child: Container(
                    decoration:ThemeHelper().containerDecoration2(),
                    padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                    child: Row(
                      children: [
                        CircleAvatar(
                          child:Image(image:AssetImage(AppImages.sugarLevelIcon)),
                        ),
                        const SizedBox(width:20.0),
                        const MediumText(text: "Sugar Level")
                      ],
                    ),
                  ),
                ),
             
                  ThemeHelper().gap(context, 0.01),
            ],
          ),
        ),
      )
    );
  }
}