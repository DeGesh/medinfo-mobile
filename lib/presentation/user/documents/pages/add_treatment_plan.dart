import 'dart:io';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/treatment_plan.dart';
import 'package:degesh/data/models/treatment_plan_step.dart';
import 'package:degesh/presentation/user/documents/blocs/add_treatment_plan_bloc.dart';
import 'package:degesh/presentation/user/documents/blocs/user_treatment_plans_bloc.dart';
import 'package:degesh/presentation/user/documents/states/add_treatment_plan_states.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';


class AddTreatmentPlan extends StatefulWidget {
  final AppUser user;
  const AddTreatmentPlan({super.key,required this.user});

  @override
  State<AddTreatmentPlan> createState() => _AddTreatmentPlanState(user);
}

class _AddTreatmentPlanState extends State<AddTreatmentPlan> {
 AppUser? user;
 _AddTreatmentPlanState(this.user);
 final TextEditingController nameController = TextEditingController();
 final TextEditingController clinicController = TextEditingController();
 final TextEditingController noteController = TextEditingController();
 final TextEditingController planController = TextEditingController();
 List plans = [];
 final GlobalKey<FormState> formkey = GlobalKey<FormState>();
  
 


 uploadMedicalRecord() async{
 if(!formkey.currentState!.validate()){
  return;
 }else{
  formkey.currentState!.validate();
  List<TreatmentPlanStep> planSteps = [];
  String planId = DateTime.now().millisecondsSinceEpoch.toString();
  TreatmentPlan treatmentPlan = TreatmentPlan(
    id: planId, 
    author: user!.uid, 
    clinic: clinicController.text, 
    date: DateFormat("yMEd").format(DateTime.now()), 
    documentUrl: "", 
    name: nameController.text, 
    note: noteController.text, 
    time: TimeOfDay.now().format(context).toString(), 
    userId: user!.uid);

    for(var plan in plans){
      TreatmentPlanStep step = TreatmentPlanStep(
        id: DateTime.now().millisecondsSinceEpoch.toString(), 
        plan: plan["plan"], 
        planId: planId, 
        step: "step ${plan["step"]}");
        planSteps.add(step);
    }

    final addTreatmentPlanBloc = context.read<AddTreatmentPlanBloc>();
    addTreatmentPlanBloc.addTreatmentPlan(treatmentPlan, planSteps);   
 }
 }

  @override
 initState(){
  super.initState();
 }
  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar(
        title: const MediumText(text: "Add Treatment plan"),
        centerTitle: true,
      ),
      body:SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key:formkey,
            child: Column(
              children: [
                ThemeHelper().gap(context, 0.01),
                Container(
                  decoration: ThemeHelper().containerDecoration(),
                  padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                  child:const Row(
                    children: [
                      Expanded(
                        child: SmallText(text: "Fill the details below to add a new Treatment plan"),
                      )
                    ],
                  ),
                ),
            
                Container(
                  padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
                  child: Column(
                    children: [
            ThemeHelper().gap(context,0.01),
                const Row(
                  children: [
                     MediumText(text: "Health Practitioner's Name"),
                  ],
                ),
                const SizedBox(height:5.0),
                TextFormField(
                  controller: nameController,
                  keyboardType: TextInputType.text,
                   style:inputStyle(),
                   decoration:InputDecoration(
                    hintText: "Health Personnel's name",
                   ),
                   validator: (value){
                    if(value!.isEmpty){
                      return "please enter health personnel's name";
                    }
                    return null;
                   },
                  ),
            
            
                  ThemeHelper().gap(context, 0.02),
               
                 
                    const Row(
                  children: [
                    MediumText(text: "Health organization,clinic or hospital Name"),
                  ],
                ),
                const SizedBox(height:5.0),
                TextFormField(controller: clinicController,
                 style:inputStyle(),
                 decoration: InputDecoration(
                  hintText: "Health Organization name"
                 ),
                 validator: (value){
                  if(value!.isEmpty){
                    return "please enter clinic name";
                  }
                  return null;
                 },
                keyboardType: TextInputType.text),
            
                ThemeHelper().gap(context,0.02),
            
            
                     Row(
                  children: [
                    MediumText(text: "Add treatment step")
                  ],
                 ),
            
                 TextFormField(
                   controller: planController,
                   style:TextStyle(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0,fontFamily: Constants().font),
                   decoration:InputDecoration(
                     hintText:"step ${plans.length + 1}",
                     border:InputBorder.none,
                     hintStyle: TextStyle(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0,fontFamily: Constants().font)
                   )
                 ),
                const SizedBox(height: 10.0),
            
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
            Row(
              children: [
                SmallText(text: "Click to save Step"),
                Icon(Icons.arrow_right,size:20.0)
              ],
            ),
            GestureDetector(
              onTap:(){
                 if(planController.text == ""){
                  ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("please a treatment plan step"));
                 }else{
                   var plan = {
                  "step" : plans.length + 1,
                  "plan" : planController.text,
                };
                setState(() {
                  plans.add(plan);
                });
                planController.clear();
                 }
              },
              child: Container(
                decoration:BoxDecoration(
                  shape:BoxShape.circle,
                  color:Constants().primaryBackground
                ),
                child: Icon(Icons.add,color:const Color(0xFFFFFFFF)),
              ),
            )
                  ],
                ),
            
                plans.isEmpty ? const SizedBox() : ThemeHelper().gap(context, 0.005),
            
                plans.isEmpty ? const SizedBox() : Row(
                  children: [MediumText(text: "Treatment plans")],
                ),
            
                Column(
                  children: plans.map((plan){
            return Row(
              children: [
                Container(
                  width:MediaQuery.of(context).size.width * 0.7,
                  child: Row(
                    children: [
                      Expanded(
                        child: SmallText(text: "step ${plan["step"]} :  ${plan["plan"]}"),
                      )
                    ],
                  ),
                ),
            
                IconButton(onPressed:(){
                  setState((){
                    plans.remove(plan);
                  });
                },icon:Icon(Icons.cancel,size:20.0)),
            
              ],
            );
                  }).toList(),
                ),
            
                ThemeHelper().gap(context, 0.02),
            
            
                     const Row(
                       children: [
                         MediumText(text: "Additional Note"),
                       ],
                     ),
                  const SizedBox(height:5.0),
                 TextFormField(
                   keyboardType: TextInputType.text,
                   controller: noteController,
            maxLines: 10,
            minLines: 2,
                   style:TextStyle(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0,fontFamily: Constants().font),
                   decoration:InputDecoration(
             hintText:"Additional Note",
             border:InputBorder.none,
             hintStyle: TextStyle(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0,fontFamily: Constants().font)
                   )
                 ),
            
                 ThemeHelper().gap(context,0.03),
              
            
             plans.isEmpty ? const SizedBox() : SizedBox(
              width:double.maxFinite,
               child: BlocConsumer<AddTreatmentPlanBloc,AddTreatmentPlanStates>(
                builder: (context,state){
                  if(state is AddingTreatmentPlan){
            return BigButton(context, text: "Save Plan", pressed: (){
                  }, isLoading: true);
                  }else{
            return BigButton(context, text: "Save Plan", pressed: (){
            uploadMedicalRecord();
                  }, isLoading: false);
                  }
                }, 
                listener: (context,state) async{
                  if(state is AddTreatmentPlanError){
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                  }else if(state is AddTreatmentPlanSuccess){
             final userTreatmentPlansBloc = context.read<UserTreatmentPlansBloc>();
            await  userTreatmentPlansBloc.addTreatmentPlan(state.treatmentPlan);
             nameController.clear();
             clinicController.clear();
             noteController.clear();
             planController.clear();
             setState(() {
               plans = [];
             });
             ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("treatment plan added successfully"));
                  }
                }),
             ),
            
                ThemeHelper().gap(context, 0.03)
            
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      )
    );
  }
}