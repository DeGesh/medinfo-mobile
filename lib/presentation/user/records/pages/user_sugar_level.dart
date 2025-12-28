
import 'package:degesh/common/helpers/helpers.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_sugar_level_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_sugar_level_states.dart';
import 'package:degesh/presentation/user/records/components/bar_graph.dart';
import 'package:degesh/presentation/user/records/pages/add_sugar_level.dart';
import 'package:degesh/presentation/user/records/pages/add_weight.dart';
import 'package:degesh/presentation/user/records/pages/sugar_level_value.dart';
import 'package:degesh/presentation/user/records/pages/user_sensitive_medical_details.dart';
import 'package:degesh/presentation/user/records/pages/weight_values.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';


class UserSugarLevel extends StatefulWidget {
  const UserSugarLevel({super.key});

  @override
  State<UserSugarLevel> createState() => _UserSugarLevelState();
}

class _UserSugarLevelState extends State<UserSugarLevel> {
  AppUser? user;


  @override
  void initState() {
    super.initState();
    final AuthBloc authBloc = context.read<AuthBloc>();
    setState(() {
      user = authBloc.appUser;
    });

    final userSugarLevelBloc = context.read<UserSugarLevelBloc>();
    userSugarLevelBloc.getUserSugarLevels(user!.uid);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        leading: IconButton(onPressed: (){
          Navigator.push(context,MaterialPageRoute(builder:(context) => UserSensitiveMedicalDetails()));
        }, icon: Icon(Icons.arrow_back)),
        title: MediumText(text: "Sugar Level Record"),
        centerTitle: true,

      ),

      body:SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03),
          child: SingleChildScrollView(
            child: BlocBuilder<UserSugarLevelBloc,UserSugarLevelStates>(
               builder:(context,state){
                if(state is GettingUserSugarLevel){
                  return Column(
                    children: [
                      ThemeHelper().gap(context,0.2),
                      Center(
                        child: ThemeHelper().pageLoader(),
                      ),
                    ],
                  );
                }else if(state is GettingUserSugarLevelSuccess){
                  return Column(
                    children:state.sugarLevels.isEmpty ? [
                      ThemeHelper().gap(context,0.02),
                     Container(
                decoration:ThemeHelper().containerDecoration2(),
                padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                child: GestureDetector(
                  onTap:(){
                  Navigator.push(context,MaterialPageRoute(builder:(context) => AddSugarLevel(user:user!)));
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const MediumText(text: "Add Latest Sugar Level"),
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
                  Navigator.push(context,MaterialPageRoute(builder:(context) => AddSugarLevel(user:user!)));
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const MediumText(text: "Add Latest Sugar Level"),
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
                        MediumText(text: "Last 10 Sugar level results(mg/dL)"),
                        GestureDetector(
                           onTap:(){
                            Navigator.push(context,MaterialPageRoute(builder:(context) => SugarLevelValues()));
                           },
                          child:Image(image:AssetImage(AppImages.eyeIcon),width:30.0)
                        )
                      ],
                    ),

                    ThemeHelper().gap(context, 0.02),
                    SizedBox(
                      height:400,
                      width:double.maxFinite,
                      child: MyBarGraph(data: state.sugarLevels,miny: 0,maxy: 200),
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
                      children: [MediumText(text: "Sugar Level calculation")],
                    ),
                    ThemeHelper().gap(context,0.01),
                 
                    Row(
                      children: [
                        SmallText(text: "Latest Sugar Level(mg/dL) : "),SmallText(text: "${state.sugarLevels[state.sugarLevels.length - 1].value}mg/dL"),
                      ],
                    ),


                   ThemeHelper().gap(context,0.01),
                 

                    Row(
                      children: [
                        MediumText(text: "Health Status : "),
                        Helpers().sugarLevelVerdict(state.sugarLevels[state.sugarLevels.length - 1].value)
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
                      Expanded(child: MediumText(text: "We can make suggestions on service providers you can reach out to so that your sugar level issues can be catered for"))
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
                } else if(state is GettingUserSugarLevelError){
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