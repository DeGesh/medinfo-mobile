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


class UpdateMedicalDetails extends StatefulWidget {
  final String editTerm;
  final UserMedicalDetail medicalDetails;
  const UpdateMedicalDetails({super.key,required this.editTerm,required this.medicalDetails});

  @override
  State<UpdateMedicalDetails> createState() => _UpdateMedicalDetailsState(editTerm,medicalDetails);
}

class _UpdateMedicalDetailsState extends State<UpdateMedicalDetails> {
  String? editTerm;
  UserMedicalDetail? medicalDetail;
  _UpdateMedicalDetailsState(this.editTerm,this.medicalDetail);
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();
   final TextEditingController heightController = TextEditingController();
  dynamic genotype = "AA";
  dynamic bloodGroup = "O+";
  List bloodGroups = ["O+","O-","A","B","AB"];
  List genotypes = ["AA","AS","SS","AC"];
 String? editValue;
 AppUser? user;


   updateDetails(){
  final userMedicalDetailsBloc  = context.read<UserMedicalDetailsBloc>();
  if(editTerm == "height"){
  if(heightController.text.isNotEmpty){
     userMedicalDetailsBloc.updateMedicalDetatils(editTerm!, heightController.text,medicalDetail!.id);
  }
  }else if(editTerm == "blood_group"){
     userMedicalDetailsBloc.updateMedicalDetatils(editTerm!, bloodGroup,medicalDetail!.id);
  }else if(editTerm == "genotype"){
      userMedicalDetailsBloc.updateMedicalDetatils(editTerm!, genotype,medicalDetail!.id);
  }
 }


 @override
  void initState() {
    super.initState();
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: MediumText(text: "Update ${editTerm}"),
        centerTitle: true,
      ),

      body:SafeArea(
        child: Container(
        
          padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04,vertical: 10.0),
          child: ListView(
            children: [
            

             const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MediumText(text: "update Medical Details")
              ],
             ),
             ThemeHelper().gap(context,0.02),

            editTerm != "height" ? const SizedBox() : const MediumText(text: "Height(Meters)"),
             editTerm != "height" ? const SizedBox() : const SizedBox(height:5.0),
            editTerm != "height" ? const SizedBox() :TextFormField(controller: heightController,
            style:inputStyle(),
            decoration:InputDecoration(hintText: medicalDetail!.height.toString()),
            keyboardType: TextInputType.number),
            editTerm != "height" ? const SizedBox() : ThemeHelper().gap(context, 0.02),
             

         editTerm != "blood_group" ? const SizedBox() :const MediumText(text: "Blood Group"),
            editTerm != "blood_group" ? const SizedBox() :Container(
      margin:const EdgeInsets.only(bottom:35.0,top:10.0),
      padding:const EdgeInsets.only(left:10.0,right:10.0),
       decoration:BoxDecoration(
        borderRadius:BorderRadius.circular(20.0),
        border:Border.all(
          color:Colors.grey,width:1.0
        ),
        color:Colors.black12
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


    editTerm != "genotype" ? const SizedBox() : const MediumText(text: "Genotype"),
       editTerm != "genotype" ? const SizedBox() :     Container(
      margin:const EdgeInsets.only(bottom:35.0,top:10.0),
      padding:const EdgeInsets.only(left:10.0,right:10.0),
       decoration:BoxDecoration(
        borderRadius:BorderRadius.circular(20.0),
        border:Border.all(
          color:Colors.grey,width:1.0
        ),
        color:Colors.black12
       ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton(
          value:genotype,
          items: genotypes.map((item){
            return DropdownMenuItem(child: Text("$item",style:GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0)),value:item);
          }).toList(), 
          onChanged: (value){
            setState(() {
              genotype = value;
            });
          }
          ),
      )
    ),
  
 
    BlocConsumer<UserMedicalDetailsBloc,UserMedicalDetailsStates>(
      builder: (context,state){
        if(state is UpdatingMedicalDetail){
          return BigButton(context, text: "Update", pressed: () async{}, isLoading: true);
        }else{
          return BigButton(context, text: "Update", pressed: (){
            updateDetails();
          }, isLoading: false);
        }
      }, 
      listener: (context,state){
        if(state is UpdatingMedicalDetailError){
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
           }else if(state is UpdatingMedicalDetailsSuccess){
            Navigator.push(context,MaterialPageRoute(builder:(context) => UserMedicalDetails()));
          
           }
      })
           
            ],
          ),
        )
        ,
      )
    );
  }
}