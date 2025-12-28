
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/user/documents/blocs/user_treatment_plans_bloc.dart';
import 'package:degesh/presentation/user/documents/pages/add_treatment_plan.dart';
import 'package:degesh/presentation/user/documents/pages/user_treatment_plan.dart';
import 'package:degesh/presentation/user/documents/states/user_treatment_plans_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class TreatmentPlans extends StatefulWidget {
  const TreatmentPlans({super.key});

  @override
  State<TreatmentPlans> createState() => _TreatmentPlansState();
}

class _TreatmentPlansState extends State<TreatmentPlans> {
 AppUser? user;
  
  @override
  initState(){
    super.initState();
    final authBloc = context.read<AuthBloc>();
    final userTreatmentPlansBloc = context.read<UserTreatmentPlansBloc>();
    setState(() {
      user = authBloc.appUser;
    });

    userTreatmentPlansBloc.getTreatmentPlans(user!.uid);
    
  }
  
  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: const MediumText(text:"Treatment plans record"),
        centerTitle: true,
      
      ),

      body:Container(
        padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.01),
        child: ListView(
          children: [
             const SizedBox(height:5.0),
            Container(
              decoration: ThemeHelper().containerDecoration2(),
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              child: Column(
                children: [
                  const Row(
                    children: [
                      Expanded(child: SmallText(text: "A record of your treatment plans,from previous or current health appointments"),)
                    ],
                  ),
                  ThemeHelper().gap(context, 0.01),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: (){
                          Navigator.push(context,MaterialPageRoute(builder:(context) => AddTreatmentPlan(user:user!)));
                        },
                        child: Container(
                          width:MediaQuery.of(context).size.width * 0.35,
                          padding:const EdgeInsets.symmetric(horizontal: 5.0,vertical: 4.0),
                          decoration: BoxDecoration(
                            border:Border.all(color:Constants().primaryBackground),
                            color:const Color(0xFFFFFFFF),
                            borderRadius:BorderRadius.circular(8),
                            boxShadow: const[
                              BoxShadow(color:Colors.grey,blurRadius: 2.0,offset: Offset(0,2)),
                               BoxShadow(color:Colors.grey,blurRadius: 2.0,offset: Offset(2,0))
                            ]
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.add,color:Constants().primaryBackground,size:20.0),
                              const MediumText(text: "Add Plan")
                            ],
                          ),
                        ),
                      
                      ),
                    ],
                  )
                ],
              ),
            ),

            ThemeHelper().gap(context, 0.01),

            BlocBuilder<UserTreatmentPlansBloc,UserTreatmentPlansStates>(
              builder: (context,state){
                if(state is GettingUserTreatmentPlans){
                  return const SizedBox();
                }else if(state is GetUserTreatmentPlansError){
               return Padding(
                 padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03,vertical: 20.0),
                 child: Row(
                    children: [
                      Expanded(child: MediumText(text: state.message))
                    ],
                  ),
               );
                }else if(state is GetUserTreatmentPlansSuccess){
                  return Column(
                     children: state.treatmentPlans.map((record){
                      return Container(
                        margin: EdgeInsets.symmetric(vertical: 2.5 ),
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
                              mainAxisAlignment: MainAxisAlignment.end,
                             children: [
                               IconButton(onPressed: (){
                                    Navigator.push(context,MaterialPageRoute(builder:(context) => UserTreatmentPlan(record:record,documentType: "Treatment Plan")));
                               },icon: const Icon(Icons.visibility,size:20.0)),
          
                               /* IconButton(onPressed: () async{
                                  try{
                                    var treatmentSteps = await FirebaseFirestore.instance.collection("treatment_plan_steps").where("plan_id",isEqualTo:record["record_id"]).get();
                                    for(var step in treatmentSteps.docs){
                                      await FirebaseFirestore.instance.collection("treatment_plan_steps").doc(step["id"]).delete();
                                    }
                                    await FirebaseFirestore.instance.collection("treatment_plans").doc(record["record_id"]).delete();
                                  }catch(e){
                                    print(e.toString());
                                  }
                               },icon: const Icon(Icons.cancel,color:Colors.red,size:20.0)),*/
                             ],
                            ),
                          ),
                        ),
                      );
                     }).toList(),
                    );
                }else{
                  return const SizedBox();
                }
              })
          
          ],
        ),
      )
    );
  }
}