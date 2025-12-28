
import 'package:degesh/common/helpers/helpers.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_weight_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_weight_states.dart';
import 'package:degesh/presentation/user/records/components/bar_graph.dart';
import 'package:degesh/presentation/user/records/pages/add_weight.dart';
import 'package:degesh/presentation/user/records/pages/user_sensitive_medical_details.dart';
import 'package:degesh/presentation/user/records/pages/weight_values.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';


class UserWeight extends StatefulWidget {
  const UserWeight({super.key});

  @override
  State<UserWeight> createState() => _UserWeightState();
}

class _UserWeightState extends State<UserWeight> {
  AppUser? user;


  @override
  void initState() {
    super.initState();
    final AuthBloc authBloc = context.read<AuthBloc>();
    setState(() {
      user = authBloc.appUser;
    });

    final userWeightBloc = context.read<UserWeightBloc>();
    userWeightBloc.getWeights(user!.uid);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        leading: IconButton(onPressed: (){
          Navigator.push(context,MaterialPageRoute(builder:(context) => UserSensitiveMedicalDetails()));
        }, icon: Icon(Icons.arrow_back)),
        title: MediumText(text: "Weight Record"),
        centerTitle: true,

      ),

      body:SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03),
          child: SingleChildScrollView(
            child: BlocBuilder<UserWeightBloc,UserWeightStates>(
               builder:(context,state){
                if(state is GettingWeight){
                  return Column(
                    children: [
                      ThemeHelper().gap(context,0.2),
                      Center(
                        child: ThemeHelper().pageLoader(),
                      ),
                    ],
                  );
                }else if(state is GettingWeightSuccess){
                  return Column(
                    children:state.weights.isEmpty ? [
                      ThemeHelper().gap(context,0.02),
                     Container(
                decoration:ThemeHelper().containerDecoration2(),
                padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                child: GestureDetector(
                  onTap:(){
                  Navigator.push(context,MaterialPageRoute(builder:(context) => AddWeight(user:user!)));
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const MediumText(text: "Add Latest Weight"),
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
                  Navigator.push(context,MaterialPageRoute(builder:(context) => AddWeight(user:user!)));
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const MediumText(text: "Add Latest Weight"),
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
                        MediumText(text: "Last 10 weight results(kg)"),
                        GestureDetector(
                           onTap:(){
                            Navigator.push(context,MaterialPageRoute(builder:(context) => WeightValues()));
                           },
                          child:Image(image:AssetImage(AppImages.eyeIcon),width:30.0)
                        )
                      ],
                    ),

                    ThemeHelper().gap(context, 0.02),
                    SizedBox(
                      height:400,
                      width:double.maxFinite,
                      child: MyBarGraph(data: state.weights,miny: 0,maxy: 400),
                    )
                  ],
                ),
              ),

              //end of graph
               ThemeHelper().gap(context, 0.01),
              Container(
                decoration: ThemeHelper().containerDecoration2(),
                padding: ThemeHelper().widgetPadding(horizontal: 10.0, vertical: 10.0),
                child:state.height == 0 ?Column(
                  children: [
                      Row(
                      children: [MediumText(text: "Body Mass Index(BMI) calculation")],
                    ),
                    ThemeHelper().gap(context,0.01),
                    Row(
                      children: [
                        Expanded(
                          child: Text("You have not updated your height for your medical ddetails and so your BMI may not be determined",style:GoogleFonts.nunitoSans(color:Colors.red,fontSize:12.0,fontWeight: FontWeight.w600)),
                        )
                      ],
                    ),
                  ],
                ) :  Column(
                  children: [
                    Row(
                      children: [MediumText(text: "Body Mass Index(BMI) calculation")],
                    ),
                    ThemeHelper().gap(context,0.01),
                    Row(
                      children: [
                        SmallText(text: "Height(M) : "),SmallText(text: "${state.height}m"),
                      ],
                    ),


                     ThemeHelper().gap(context,0.01),
                    Row(
                      children: [
                        SmallText(text: "Latest Weight(kg) : "),SmallText(text: "${state.weights[state.weights.length - 1].value}Kg"),
                      ],
                    ),


                   ThemeHelper().gap(context,0.01),
                    Row(
                      children: [
                        MediumText(text: "BMI  : "),MediumText(text: "${Helpers().bmiCalculation(height:state.height,weight: state.weights[state.weights.length - 1].value)}"),
                      ],
                    ),

                    ThemeHelper().gap(context, 0.01),

                    Row(
                      children: [
                        MediumText(text: "Health Status : "),
                        Helpers().bmiVerdict(Helpers().bmiCalculation(height:state.height,weight: state.weights[state.weights.length - 1].value))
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
                } else if(state is GettingWeightError){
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