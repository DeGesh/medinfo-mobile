
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/prescription.dart';
import 'package:degesh/data/models/prescription_steps.dart';
import 'package:degesh/presentation/user/documents/blocs/add_prescription_bloc.dart';
import 'package:degesh/presentation/user/documents/blocs/user_prescription_bloc.dart';
import 'package:degesh/presentation/user/documents/states/add_prescription_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class AddPrescription extends StatefulWidget {
  final AppUser user;
  const AddPrescription({super.key,required this.user});

  @override
  State<AddPrescription> createState() => _AddPrescriptionState(user);
}

class _AddPrescriptionState extends State<AddPrescription> {
   AppUser? user;
   _AddPrescriptionState(this.user);
   final TextEditingController nameController = TextEditingController();
   final TextEditingController clinicController = TextEditingController();
   final TextEditingController prescriptionController = TextEditingController();
   List prescriptions = [];
   final GlobalKey<FormState> formkey = GlobalKey<FormState>();
 


   savePrescription() async{
    if(!formkey.currentState!.validate()){
      return;
    }else{
          formkey.currentState!.save();
          var prescriptionId = DateTime.now().millisecondsSinceEpoch.toString();
          List<PrescriptionSteps> steps = [];
          Prescription data = Prescription(
            author: user!.uid, 
            clinic: clinicController.text,
             date: DateFormat("yMEd").format(DateTime.now()),
             id: prescriptionId, 
             name: nameController.text, 
             time: TimeOfDay.now().format(context).toString(),
              userId: user!.uid
              );


          for(var prescription in prescriptions){
            var stepId = DateTime.now().millisecondsSinceEpoch.toString();
            PrescriptionSteps prescriptionSteps = PrescriptionSteps(
              id: stepId, 
              prescription: prescription["prescription"],
               prescriptionId: prescriptionId, 
               step: prescription["step"]);
           steps.add(prescriptionSteps);
          }

          final addPrescriptionBloc = context.read<AddPrescriptionBloc>();
          addPrescriptionBloc.addPrescription(data, steps);
    }
       
   }


   @override
   void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: Color(0xFFFFFFFF),
      appBar:AppBar(
        title: MediumText(text: "Add Prescription"),
        centerTitle:true,
     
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
                    child: Row(
                      children: [
                        Expanded(
                          child: SmallText(text: "Fill the form below to add prescription"),
                        )
                      ],
                    ),
                  ),
              
                  const SizedBox(height:20.0),
              
                   Container(
                    padding: EdgeInsets.symmetric(horizontal: 15.0),
                    child: Column(
                      children: [
                           Row(
                    children: [
                      MediumText(text: "Health Practitioner Name"),
                    ],
                  ),
                  const SizedBox(height:5.0),
                   TextFormField(controller: nameController,
                   keyboardType: TextInputType.text,
                   style:inputStyle(),
                   decoration:InputDecoration(
                    hintText: "Practitioner's name"
                   ),validator:(value){
                    if(value!.isEmpty){
                      return "add practitioner's name";
                    }
                    return null;
                   }
                   ),


                   ThemeHelper().gap(context,0.03),
              
              
                      Row(
                    children: [
                      MediumText(text: "Clinic/Health Organization"),
                    ],
                  ),
                  const SizedBox(height:5.0),
                   TextFormField(
                    controller: clinicController,
                    keyboardType: TextInputType.text,
                    style:inputStyle(),
                    decoration:InputDecoration(
                      hintText: "clinic/health organization"
                    ),
                    validator: (value){
                      if(value!.isEmpty){
                        return "add clinic name";
                      }
                      return null;
                    },
                    ),

                    ThemeHelper().gap(context,0.03),
                      
                   Row(
                    children: [
                      MediumText(text: "New Prescription step"),
                    ],
                  ),
                  const SizedBox(height:5.0),
                   TextFormField(
                     controller: prescriptionController,
                     style:TextStyle(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0,fontFamily: Constants().font),
                     decoration:InputDecoration(
                                 hintText:"step ${prescriptions.length + 1}",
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
                Icon(Icons.arrow_right)
              ],
                      ),
                      IconButton(onPressed: (){
                      var prescription = {
                        "step" : prescriptions.length + 1,
                        "prescription" : prescriptionController.text
                      };
                      setState(() {
                        prescriptions.add(prescription);
                      
                      });
                      prescriptionController.clear();
                                      }, icon:Icon(Icons.add,color:Constants().primaryBackground,size:20.0))],
                   ),
              
              
                  prescriptions.isEmpty ? const SizedBox() : const SizedBox(height:20.0),
              
                   prescriptions.isEmpty ? const SizedBox() : Row(
                     children: [
                       const MediumText(text: "Prescriptions:"),
                     ],
                   ),
              
                   prescriptions.isEmpty ? const SizedBox() : Column(
                    children: prescriptions.map((prescription){
                      return Row(
                        children: [
                          Container(
                            width:MediaQuery.of(context).size.width * 0.7,
                            child: Row(
                              children: [
                                Expanded(
                                  child: SmallText(text: "step ${prescription["step"]} ${prescription["prescription"]}"),
                                )
                              ],
                            ),
                          ),
                          IconButton(icon:Icon(Icons.cancel,color:Colors.red),onPressed:(){
                            setState(() {
                              prescriptions.remove(prescription);
                            });
                          })
                        ],
                      );
                    }).toList(),
                   ),

                   ThemeHelper().gap(context, 0.03),
              
                 prescriptions.isEmpty ? const SizedBox() :  const SizedBox(height:10.0),
             prescriptions.isEmpty ? const SizedBox() :    SizedBox(
                  width:double.maxFinite,
                  child: BlocConsumer<AddPrescriptionBloc,AddPrescriptionStates>(
                    builder: (context,state){
                      if(state is AddingPrescription){
                        return BigButton(context, text: "Save Prescription", pressed: (){
                     }, isLoading: true);
                      }else{
                        return BigButton(context, text: "Save Prescription", pressed: (){
                      savePrescription();
                     }, isLoading: false);
                      }
                    }, listener:(context,state) async{
                      if(state is AddPrescriptionError){
                        ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                      }else if(state is AddPrescriptionSuccess){
                        final userPrescriptionBloc = context.read<UserPrescriptionBloc>();
                        await userPrescriptionBloc.addPrescription(state.prescription);
                        nameController.clear();
                        prescriptionController.clear();
                        clinicController.clear();
                        setState(() {
                          prescriptions = [];
                        });

                        ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage('prescription added successfully'));
                      }
                    }),
                )
              
              
               
               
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