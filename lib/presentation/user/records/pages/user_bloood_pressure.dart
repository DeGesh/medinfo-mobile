
import 'package:degesh/common/helpers/helpers.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_blood_pressure_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_blood_pressure_states.dart';
import 'package:degesh/presentation/user/records/blocs/user_weight_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_weight_states.dart';
import 'package:degesh/presentation/user/records/components/bar_graph.dart';
import 'package:degesh/presentation/user/records/pages/add_blood_pressure.dart';
import 'package:degesh/presentation/user/records/pages/add_weight.dart';
import 'package:degesh/presentation/user/records/pages/blood_pressure_values.dart';
import 'package:degesh/presentation/user/records/pages/user_sensitive_medical_details.dart';
import 'package:degesh/presentation/user/records/pages/weight_values.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';


class UserBloodPressure extends StatefulWidget {
  const UserBloodPressure({super.key});

  @override
  State<UserBloodPressure> createState() => _UserBloodPressureState();
}

class _UserBloodPressureState extends State<UserBloodPressure> {
  AppUser? user;


  @override
  void initState() {
    super.initState();
    final AuthBloc authBloc = context.read<AuthBloc>();
    setState(() {
      user = authBloc.appUser;
    });

    final userBloodPressureBloc = context.read<UserBloodPressureBloc>();
    userBloodPressureBloc.getBloodPressures(user!.uid);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        leading: IconButton(onPressed: (){
          Navigator.push(context,MaterialPageRoute(builder:(context) => UserSensitiveMedicalDetails()));
        }, icon: Icon(Icons.arrow_back)),
        title: MediumText(text: "Blood Pressure Record"),
        centerTitle: true,

      ),

      body:SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03),
          child: SingleChildScrollView(
            child: BlocBuilder<UserBloodPressureBloc,UserBloodPressureStates>(
               builder:(context,state){
                if(state is GettingBloodPressures){
                  return Column(
                    children: [
                      ThemeHelper().gap(context,0.2),
                      Center(
                        child: ThemeHelper().pageLoader(),
                      ),
                    ],
                  );
                }else if(state is GettingBloodPressureSuccess){
                  return Column(
                    children:state.bloodPressures.isEmpty ? [
                      ThemeHelper().gap(context,0.02),
                     Container(
                decoration:ThemeHelper().containerDecoration2(),
                padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                child: GestureDetector(
                  onTap:(){
                  Navigator.push(context,MaterialPageRoute(builder:(context) => AddBloodPressure(user:user!)));
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const MediumText(text: "Add Latest Blood Pressure"),
                     Container(
                      decoration:ThemeHelper().containerDecoration2(),
                      padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                       child:  CircleAvatar(
                         child: Image(image:AssetImage(AppImages.addIcon))
                       ),
                                       )
                    ],
                  ),
                ),
              )
                    ] : [
                        ThemeHelper().gap(context,0.02),
                           Container(
                decoration:ThemeHelper().containerDecoration2(),
                padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                child: GestureDetector(
                  onTap:(){
                  Navigator.push(context,MaterialPageRoute(builder:(context) => AddBloodPressure(user:user!)));
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const MediumText(text: "Add Latest Blood Pressure"),
                     Container(
                      decoration:ThemeHelper().containerDecoration2(),
                      padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                       child:  CircleAvatar(
                         child: Image(image:AssetImage(AppImages.addIcon))
                       ),
                                       )
                    ],
                  ),
                ),
              ),

              ThemeHelper().gap(context, 0.01),

              //graph
              Container(
                decoration: ThemeHelper().containerDecoration2(),
                padding: ThemeHelper().widgetPadding(horizontal: 10.0, vertical: 20.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment:MainAxisAlignment.spaceBetween,
                      children: [
                        MediumText(text: "Last 10 Systolic Blood Pressure (mm Hg)"),
                        GestureDetector(
                           onTap:(){
                            Navigator.push(context,MaterialPageRoute(builder:(context) => BloodPressureValues()));
                           },
                          child:Image(image:AssetImage(AppImages.eyeIcon),width:30.0)
                        )
                      ],
                    ),

                    ThemeHelper().gap(context, 0.02),
                    SizedBox(
                      height:400,
                      width:double.maxFinite,
                      child: MyBarGraph(data: state.bloodPressures,miny: 0,maxy: 200),
                    )
                  ],
                ),
              ),

              //end of graph
               ThemeHelper().gap(context, 0.01),
              Container(
                decoration: ThemeHelper().containerDecoration2(),
                padding: ThemeHelper().widgetPadding(horizontal: 10.0, vertical: 10.0),
                child:  Column(
                  children: [
                    Row(
                      children: [MediumText(text: "Blood Pressure Estimation")],
                    ),
                    ThemeHelper().gap(context,0.01),
                  


                     ThemeHelper().gap(context,0.01),
                    Row(
                      children: [
                        SmallText(text: "Latest BP(mm Hg) : "),SmallText(text: "${state.bloodPressures[state.bloodPressures.length - 1].value} mm Hg"),
                      ],
                    ),


                  

                    ThemeHelper().gap(context, 0.01),

                    Row(
                      children: [
                        MediumText(text: "Health Status : "),
                        Helpers().bloodPressureVerdict(state.bloodPressures[state.bloodPressures.length - 1].value.toInt())
                      ],
                    )

                  
                  ],
                ),
              ),


              ThemeHelper().gap(context, 0.01),

              Container(
               padding: ThemeHelper().widgetPadding(horizontal: 10.0, vertical: 10.0),
               decoration: ThemeHelper().containerDecoration2(),
               child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: MediumText(text: "We can make suggestions on service providers you can reach out to so that your weight issues can be catered for"))
                    ],
                  ),

                  ThemeHelper().gap(context, 0.01),
                  SizedBox(width:double.maxFinite,
                  child: BigButton(context, text: 'View Suggestions', pressed:(){} , isLoading:false),
                  )
                ],
               ),
              ),

              ThemeHelper().gap(context, 0.03)






                    ] ,
                  );
                } else if(state is GettingBloodPressureError){
                  return SizedBox(
                    child: Center(child: MediumText(text: state.message)),
                  );
                }else{
                  return const SizedBox();
                }
               }
            ),
          ),
        ),
      )
    );
  }
}