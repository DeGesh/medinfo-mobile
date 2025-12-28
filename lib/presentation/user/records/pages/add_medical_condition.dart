import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/medical_condition.dart';
import 'package:degesh/presentation/user/records/blocs/add_medical_condition_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/add_medical_condition_states.dart';
import 'package:degesh/presentation/user/records/blocs/user_medical_condition_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddMedicalCondition extends StatefulWidget {
  final AppUser user;
  const AddMedicalCondition({super.key,required this.user});

  @override
  State<AddMedicalCondition> createState() => _AddMedicalConditionState(user);
}

class _AddMedicalConditionState extends State<AddMedicalCondition> {
  AppUser? user;
  _AddMedicalConditionState(this.user);
  final TextEditingController conditionController = TextEditingController();
  final TextEditingController description = TextEditingController();
  final GlobalKey<FormState>  formkey = GlobalKey<FormState>();

  saveCondition(){
   if(!formkey.currentState!.validate()){
    return;
   }else{
    formkey.currentState!.save();
    final addMedicalConditionBloc = context.read<AddMedicalConditionBloc>();
     MedicalCondition condition = MedicalCondition(condition: conditionController.text, 
    description: description.text, id: DateTime.now().millisecondsSinceEpoch.toString(), userId: user!.uid);
    addMedicalConditionBloc.addMedicalCondition(condition);
   }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: MediumText(text: "Add medical condition")),

      body:SafeArea(child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.02,vertical: 10.0),
          child: Form(
           key:formkey,
           child: Container(
             decoration: ThemeHelper().containerDecoration2(),
             padding: ThemeHelper().widgetPadding(horizontal: 10.0, vertical: 10.0),
             child: Column(
               children: [
                 Row(
                   children: [
                     Expanded(
                       child: SmallText(text: "Please add your medical condition details below"),
                     )
                   ],
                 ),

                 ThemeHelper().gap(context, 0.02),

                 Row(
                   children: [
                     MediumText(text:"condition"),
                   ],
                 ),

                 const SizedBox(height:5.0),
                 TextFormField(
                  controller:conditionController,
                  keyboardType:TextInputType.number,
                  style:inputStyle(),
                  validator:(value){
                    if(value!.isEmpty){
                      return "please enter your Medical Condition";
                    }
                    return null;
                  }

                 ),


                 ThemeHelper().gap(context,0.02),
                   Row(
                   children: [
                     MediumText(text:"Description"),
                   ],
                 ),
                 const SizedBox(height:5.0),

                 TextFormField(
                  controller: description,
                  maxLines: 5,
                  minLines: 2,
                  style:inputStyle(),
                  validator:(value){
                    if(value!.isEmpty){
                      return "please briefly describe the condition";
                    }
                    return null;
                  }
                 ),
                 

                 ThemeHelper().gap(context, 0.02),
                 SizedBox(width:double.maxFinite,
                 child: BlocConsumer<AddMedicalConditionBloc,AddMedicalConditionStates>(
                  builder:(context,state){
                    if(state is AddingUserMedicalCondition){
                      return BigButton(context, text: "Save", pressed: (){}, isLoading:true);
                    }else{
                      return BigButton(context, text: "Save", pressed: (){
                        saveCondition();
                      }, isLoading:false);
                    }
                  }, 
                  listener:(context,state) async{
                    if(state is AddUserMedicalConditionError){
                      ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                    }
                    if(state is AddUserMedicalConditionSuccess){
                      conditionController.clear();
                      description.clear();
                      final userMedicalConditionBloc = context.read<UserMedicalConditionBloc>();
                     await userMedicalConditionBloc.addMedicalCondition(state.condition);
                     ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("medical condition added successfully"));
                    }
                  }),
                 ),

                 ThemeHelper().gap(context, 0.02)

               ],
             ),
           ),
          ),
        ),
      ))
    );
  }
}