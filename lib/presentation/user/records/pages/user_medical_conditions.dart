
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/medical_condition.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/delete_medical_condition_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/delete_medical_condition_states.dart';
import 'package:degesh/presentation/user/records/blocs/user_medical_condition_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_medical_condition_states.dart';
import 'package:degesh/presentation/user/records/pages/add_medical_condition.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class UserMedicalConditions extends StatefulWidget {
  const UserMedicalConditions({super.key});
  @override
  State<UserMedicalConditions> createState() => _UserMedicalConditionsState();
}

class _UserMedicalConditionsState extends State<UserMedicalConditions> {
AppUser? user;
MedicalCondition? activeCondition;
int? activeConditionIndex;


 @override
 void initState() {
    super.initState();
    final authBloc = context.read<AuthBloc>();
    setState(() {
      user = authBloc.appUser;
    });
  final userMedicalConditionBloc = context.read<UserMedicalConditionBloc>();
  userMedicalConditionBloc.getMedicalConditions(user!.uid);
  }
 


 confirmDelete() async{
await showDialog(context: context, 
  builder: (BuildContext context){
   return StatefulBuilder(builder: (BuildContext context,setstate){
      return AlertDialog(
      title: MediumText(text:"Confirm Delete"),
      content:Text("Are you sure you want to delete this medical condition"),
      actions: [
      BlocConsumer<DeleteMedicalConditionBloc,DeleteMedicalConditionStates>(
        builder: (context,state){
          if(state is DeletingMedicalCondition){
            return  TextButton(onPressed: () async{}, child:Text("Deleting...",style:GoogleFonts.nunitoSans(color:Colors.red,fontSize:12.0,fontWeight:FontWeight.w500)));
          }else{
            return  TextButton(onPressed: () async{
              final deleteBloc = context.read<DeleteMedicalConditionBloc>();
              deleteBloc.deleteMedicalCondition(activeCondition!, activeConditionIndex!);
            }, child:Text("Delete",style:GoogleFonts.nunitoSans(color:Colors.red,fontWeight:FontWeight.w500,fontSize:13.0)));
          }
        }, 
        listener: (context,state) async{
          if(state is DeleteMedicalConditionError){
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
          }else if(state is DeleteMedicalConditionSuccess){
           final userMedicalConditionBloc = context.read<UserMedicalConditionBloc>();
          await userMedicalConditionBloc.removeMedicalCondition(state.medicalConditionIndex);
            setstate((){
              activeCondition = null;
              activeConditionIndex= null;
            });

            Navigator.pop(context);
          }
        }) ,
        TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text("Cancel",style:GoogleFonts.nunitoSans(color:Colors.green,fontWeight:FontWeight.w500,fontSize:13.0)))
      ],
    );
   });
  }
  );
  setState((){});
}
 
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      
        title:const MediumText(text: "Medical Conditions"),
        centerTitle: true,
      ),
     

      body:SafeArea(child: ListView(
        children: [
          ThemeHelper().gap(context,0.005),
          Container(
            decoration: ThemeHelper().containerDecoration(),
            padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
            child: const Row(
              children: [
                Expanded(child: SmallText(text: "Please fill out any underlying medical condition you may have which will help our help professionals make better decisions"))
              ],
            ),
          ),

          ThemeHelper().gap(context,0.005),
          SizedBox(
            height:MediaQuery.of(context).size.height * 0.7,
            child: Column(
              children: [
                Expanded(
                  child: BlocBuilder<UserMedicalConditionBloc,UserMedicalConditionStates>(builder: (context,state){
                    if(state is GettingUserMedicalCondition){
                      return MediumText(text: "Loading");
                    }else if(state is GetUserMedicalConditionError){
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03),
                        child: Row(
                          children: [
                            Expanded(child: MediumText(text: state.message))
                          ],
                        ),
                      );
                    }else if(state is GetUserMedicalConditionSuccess){
                      return SingleChildScrollView(
                            physics: const ScrollPhysics(),
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: state.conditions.length,
                              itemBuilder: (context,index){
                                final MedicalCondition condition = state.conditions[index];
                                return Container(
                                  margin:const EdgeInsets.only(bottom:5.0),
                                  decoration: ThemeHelper().containerDecoration(),
                                  padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 5.0),
                                  child: ListTile(
                                    title: Row(
                                      children: [
                                        Expanded(child: MediumText(text: condition.condition.toUpperCase())),
                                      ],
                                    ),

                                    trailing: IconButton(onPressed: ()async{
                                      setState(() {
                                        activeCondition = condition;
                                        activeConditionIndex = state.conditions.indexOf(condition);
                                      });
                                      confirmDelete();
                                    },icon:const Icon(Icons.cancel)),

                                    subtitle: Row(
                                      children: [
                                        Expanded(
                                          child: SmallText(text: condition.description),
                                        )
                                      ],
                                    ),
                                  ),
                                );
                              },
                              ),
                          );
                    }else{
                      return const SizedBox();
                    }
                  })
                  
                  
                  
                  
                  
                 
                )
              ],
            ),
          )
        ],
      )),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Constants().primaryBackground,
        onPressed:(){
         Navigator.push(context,MaterialPageRoute(builder:(context) => AddMedicalCondition(user: user!)));
        },child: const Icon(Icons.add,color:Color(0xFFFFFFFF),size:20.0),),
    );
  }
}