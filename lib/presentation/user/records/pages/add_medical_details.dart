

import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/user_medical_detail.dart';
import 'package:degesh/presentation/user/records/blocs/user_medical_details_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_medical_details_states.dart';
import 'package:degesh/presentation/user/records/pages/user_medical_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class AddMedicalDetails extends StatefulWidget {
  const AddMedicalDetails({super.key});

  @override
  State<AddMedicalDetails> createState() => _AddMedicalDetailsState();
}

class _AddMedicalDetailsState extends State<AddMedicalDetails> {
 final TextEditingController heightController = TextEditingController();
  dynamic genotype = "AA";
  dynamic bloodGroup = "O+";
  List bloodGroups = ["O+","O-","A","B","AB"];
  List genotypes = ["AA","AS","SS","AC"];
  bool isLoading = false;
  bool showError = false;
  String? error;
 String? medicalDetailsId;
 String? editTerm;
 String? editValue;
 AppUser? user;
 final GlobalKey<FormState> formkey = GlobalKey<FormState>();

  saveMedicalDetails() async{
  if(!formkey.currentState!.validate()){
    return;
  }else{
    formkey.currentState!.save();
    final userMedicalDetailsBloc = context.read<UserMedicalDetailsBloc>();
    UserMedicalDetail details = UserMedicalDetail(
      id: DateTime.now().millisecondsSinceEpoch.toString(), bloodGroup : bloodGroup, genotype: genotype, height:  double.parse(heightController.text), userId: user!.uid
      );
      userMedicalDetailsBloc.saveMedicalDetails(details, user!.uid);
  }
 }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:MediumText(text: "Add Medical Details"),
        centerTitle: true,
      ),

      body:SafeArea(
        child: Container(
         
            padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04,vertical: 10.0),
            child: Form(
              key:formkey,
              child: ListView(
                children: [
                 const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MediumText(text: "Add your medical details below")
                  ],
                 ),
                 ThemeHelper().gap(context,0.02),
                        
                 const MediumText(text: "Height(Meters)"),
                 const SizedBox(height:5.0),
                TextFormField(
                  style:inputStyle(),
                  decoration:InputDecoration(hintText: "Height"),
                  controller: heightController,
                  keyboardType: TextInputType.number,
                  validator:(value){
                    if(value!.isEmpty){
                      return "please add your height";
                    }
                    return null;
                  }
                ),
                        
                ThemeHelper().gap(context, 0.02),
                 
                 const MediumText(text: "Blood Group"),
                Container(
                  margin:const EdgeInsets.only(bottom:20.0,top:5.0),
                  padding:const EdgeInsets.only(left:10.0,right:10.0),
                   decoration:BoxDecoration(
                        borderRadius:BorderRadius.circular(20.0),
                        border:Border.all(
              color:Colors.grey,width:1.0
                        ),
                        color:Colors.transparent
                   ),
                  child: DropdownButtonHideUnderline(
                        child: DropdownButton(
              value:bloodGroup,
              items: bloodGroups.map((item){
                return DropdownMenuItem(child: Text("$item",style:GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0)),value:item);
              }).toList(), 
              onChanged: (value){
                setState(() {
                  bloodGroup = value;
                });
              }
              ),
                  )
                ),
                        
                        
                const MediumText(text: "Genotype"),
                Container(
                  margin:const EdgeInsets.only(bottom:35.0,top:5.0),
                  padding:const EdgeInsets.only(left:10.0,right:10.0),
                   decoration:BoxDecoration(
                        borderRadius:BorderRadius.circular(20.0),
                        border:Border.all(
              color:Colors.grey,width:1.0
                        ),
                        color:Colors.transparent
                   ),
                  child: DropdownButtonHideUnderline(
                        child: DropdownButton(
              value:genotype,
              items: genotypes.map((item){
                return DropdownMenuItem(child: Text("$item",style:TextStyle(fontFamily: Constants().font,color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0)),value:item);
              }).toList(), 
              onChanged: (value){
                setState(() {
                  genotype = value;
                });
              }
              ),
                  )
                ),
              
              showError == false ? const SizedBox() : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("$error",style:TextStyle(fontFamily: Constants().font,color:Colors.red,fontWeight:FontWeight.bold))
                ],
              ),
                BlocConsumer<UserMedicalDetailsBloc,UserMedicalDetailsStates>(
                  builder: (context,state){
                    if(state is SavingMedicalDetails){
                      return BigButton(context, text: "Upload", pressed: () async{}, isLoading:true);
                    }else{
                      return BigButton(context, text: "Upload", pressed: (){
                        saveMedicalDetails();
                      }, isLoading:false);
                    }
                  }, 
                  listener: (context,state){
                    if(state is SavaingMedicalDetailsSuccess){
                      heightController.clear();
                      setState((){
                         genotype = "AA";
                         bloodGroup = "O+";
                      });
                       Navigator.pop(context);
                    }else if(state is SavingMedicalDetailsError){
                      Navigator.push(context,MaterialPageRoute(builder:(context) => UserMedicalDetails()));
                    }
                  })
               
                ],
              ),
            ),
          ),
      )
    );
  }
}