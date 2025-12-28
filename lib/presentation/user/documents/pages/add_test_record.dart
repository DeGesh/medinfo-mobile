import 'dart:io';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/test_result.dart';
import 'package:degesh/presentation/user/documents/blocs/add_test_record_bloc.dart';
import 'package:degesh/presentation/user/documents/blocs/user_medical_test_results_bloc.dart';
import 'package:degesh/presentation/user/documents/states/add_test_record_states.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';


class AddTestRecord extends StatefulWidget {
  final AppUser user;
  const AddTestRecord({super.key,required this.user});

  @override
  State<AddTestRecord> createState() => _AddTestRecordState(user);
}

class _AddTestRecordState extends State<AddTestRecord> {
  AppUser? user;
  _AddTestRecordState(this.user);
 String? fileName = "Select Test Document";
 dynamic fileSize;
 String? fileError;
 File? _file;
 final TextEditingController nameController = TextEditingController();
 final TextEditingController clinicController = TextEditingController();
 final TextEditingController noteController = TextEditingController();
 final GlobalKey<FormState> formkey = GlobalKey<FormState>();
  
    Future<void> pickfile() async{
 final result = await FilePicker.platform.pickFiles(
  type:FileType.custom,
  allowedExtensions: ['pdf']
 );
 if(result != null){
  File file = File(result.files.first.path!);
  String? name = result.files.first.name;
   setState(() {
   _file = file;
   fileName = name;
   });
   print(_file);
 }
 }


 uploadTestRecord(){
   if(!formkey.currentState!.validate()){
    return;
   }else{
    formkey.currentState!.save();
    TestResult data = TestResult(id: DateTime.now().millisecondsSinceEpoch.toString(),
     author: user!.uid, clinic: clinicController.text, date: DateFormat("yMEd").format(DateTime.now()), documentUrl: "", 
     name: nameController.text, note: noteController.text, time: TimeOfDay.now().format(context).toString(), 
     userId: user!.uid);
    final addTestRecordBloc = context.read<AddTestRecordBloc>();
    addTestRecordBloc.addTestRecord(data, _file, fileName!);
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
        title: const MediumText(text: "Add Test record"),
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
                  child: Row(
                    children: [
                      Expanded(
                        child: SmallText(text: "Fill the details below to add a new test record"),
                      )
                    ],
                  ),
                ),
            
                Container(
                  padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
                  child: Column(
                    children: [
            ThemeHelper().gap(context,0.01),
                Row(
                  children: [
                    const MediumText(text: "Test result Name"),
                  ],
                ),
                TextFormField(controller: nameController,
                style:inputStyle(),
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  hintText: "Test name",
                ),
                validator: (value){
                  if(value!.isEmpty){
                    return "please enter the name of this medical test";
                  }
                  return null;
                },
                ),
            
            
                  ThemeHelper().gap(context, 0.02),
                 
                   const Row(
                  children: [
                    MediumText(text: "Clinic/Hospital Name"),
                  ],
                ),
                TextFormField(
                  controller: clinicController,
                  style:inputStyle(),
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    hintText: "Clinic/Hospital name",
                  ),
                  validator:(value){
                    if(value!.isEmpty){
                      return "please enter clini/hopsital name";
                    }
                    return null;
                  }
                  ),
               
                    ThemeHelper().gap(context, 0.02),

                  const Row(
                     children: [
                        MediumText(text: "Note/result"),
                     ],
                   ),
                TextFormField(
                  controller: noteController,
                  style:inputStyle(),
                  minLines: 1,
                  maxLines: 10,
                  decoration:InputDecoration(hintText: "Result content")
                ),


                ThemeHelper().gap(context, 0.02),
            
                  const Row(
                    children: [
                      MediumText(text: "Select Document(if any)")
                    ],
                  ), 
            
                   TextFormField(
                               readOnly:  true,
                               onTap:(){
                                 pickfile();
                               },
                               style:TextStyle(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0,fontFamily: Constants().font),
                               decoration:InputDecoration(
                                 hintText:"$fileName",
                                 border:InputBorder.none,
                                 hintStyle: TextStyle(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0,fontFamily: Constants().font)
                               )
                   ),


                   ThemeHelper().gap(context, 0.03),
            
                SizedBox(
                  width:double.maxFinite,
                  child: BlocConsumer<AddTestRecordBloc,AddTestRecordStates>(
            builder:(context,state){
              if(state is AddingTestRecord){
                return BigButton(context, text: "Save Test Record", pressed: (){
                  }, isLoading:true);
              }else{
                return BigButton(context, text: "Save Test Record", pressed: (){
            uploadTestRecord();
                  }, isLoading: false);
              }
            }, listener: (context,state) async{
              if(state is AddTestRecordError){
                ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
              }else if(state is AddTestRecordSuccess){
                final userMedicalTestResultsBloc = context.read<UserMedicalTestResultsBloc>();
                await userMedicalTestResultsBloc.addTestResult(state.testResult);
                nameController.clear();
                clinicController.clear();
                noteController.clear();
                setState(() {
                  fileName = "Select Test Document";
                  _file = null;
                });
                 ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("Test result added successfully"));
              }
            }),
                ),
            
                ThemeHelper().gap(context, 0.03),
            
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