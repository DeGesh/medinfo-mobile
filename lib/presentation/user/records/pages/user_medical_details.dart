
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/bigtext.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/error_display.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/modal_top.dart';
import 'package:degesh/common/widgets/textinput.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/user_medical_detail.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_record_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_record_states.dart';
import 'package:degesh/presentation/user/records/pages/add_medical_details.dart';
import 'package:degesh/presentation/user/records/pages/medical_information_home.dart';
import 'package:degesh/presentation/user/records/pages/update_medical_details.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class UserMedicalDetails extends StatefulWidget {
  final String? message;
  const UserMedicalDetails({super.key,this.message});

  @override
  State<UserMedicalDetails> createState() => _UserMedicalDetailsState(message);
}

class _UserMedicalDetailsState extends State<UserMedicalDetails> {
  String? message;
  _UserMedicalDetailsState(this.message);
  DocumentSnapshot? medicalDetails;
  bool hasMedicalRecords = false;
  AppUser? user;


  @override
  void initState() {
    super.initState();
    final authBloc = context.read<AuthBloc>();
    final userRecordBloc = context.read<UserRecordBloc>();
    setState((){
      user  = authBloc.appUser;
    });
    userRecordBloc.getMedicalDetails(user!.uid);

  }
  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => MedicalInformationHome()), (route) => false);
        }, icon: Icon(Icons.arrow_back)),
        title: const MediumText(text:"Medical Details"),
        centerTitle: true,
      ),

    

      body:SafeArea(
        child: BlocConsumer<UserRecordBloc,UserRecordStates>(
           builder:(context,state){
            if(state is GettingMedicalDetails){
              return ThemeHelper().pageLoader();
            }else if(state is GettingMedicalDetailsSuccess){
              return ListView(
            children: [
              ThemeHelper().gap(context,0.01),
              message == null ? const SizedBox() : ErrorDisplay(message: message!),
              state.medicalDetails.id.isEmpty ? Container(
                margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.02),
                decoration:ThemeHelper().containerDecoration2(),
                padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                child: GestureDetector(
                  onTap:(){
                  Navigator.push(context,MaterialPageRoute(builder:(context) => AddMedicalDetails()));
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const MediumText(text: "Add medical details"),
                     GestureDetector(
                      onTap:(){
                        Navigator.push(context,MaterialPageRoute(builder:(context) => AddMedicalDetails()));
                      },
                      child:Container(
                    decoration:ThemeHelper().containerDecoration2(),
                    padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                    child:  CircleAvatar(
                          child: Image(image:AssetImage(AppImages.addIcon))
                        ),
                  )
                     )
                    ],
                  ),
                ),
              ) : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Container(
                  decoration:ThemeHelper().containerDecoration2(),
                  padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                  child:const Row(
                    children: [
                      MediumText(text: "My medical details"),
                    ],
                  ),
                ),
              ),
          
              ThemeHelper().gap(context, 0.01),
             Padding(
             padding: EdgeInsets.symmetric(horizontal: 15.0,vertical:10.0),
             child: Column(
              children: [
                
                Container(
                  decoration:ThemeHelper().containerDecoration2(),
                  padding:ThemeHelper().widgetPadding(horizontal:15.0,vertical:10.0),
                  child: Row(
                    mainAxisAlignment:MainAxisAlignment.spaceBetween,
                    children: [
                      const MediumText(text: "Height"),
                      Row(
                        children: [
                          MediumText(text: state.medicalDetails.height.toString()),
                          const SizedBox(width:10.0),
                          IconButton(onPressed:(){
                            Navigator.push(context,MaterialPageRoute(builder:(context) => UpdateMedicalDetails(editTerm: "height", medicalDetails: state.medicalDetails)));
                          },icon:Icon(Icons.edit,color:Constants().primaryBackground,size:20.0))
                        ],
                      )
                    ],
                  ),
                ),
             
                ThemeHelper().gap(context, 0.01),
             
                
             
            
             
                Container(
                  decoration:ThemeHelper().containerDecoration2(),
                  padding:ThemeHelper().widgetPadding(horizontal:15.0,vertical:10.0),
                  child: Row(
                    mainAxisAlignment:MainAxisAlignment.spaceBetween,
                    children: [
                      const MediumText(text: "Blood Group"),
                      Row(
                        children: [
                          MediumText(text: state.medicalDetails.bloodGroup),
                          const SizedBox(width:10.0),
                          IconButton(onPressed:(){
                           Navigator.push(context,MaterialPageRoute(builder:(context) => UpdateMedicalDetails(editTerm: "blood_group", medicalDetails: state.medicalDetails)));
                          },icon:Icon(Icons.edit,color:Constants().primaryBackground,size:20.0))
                        ],
                      )
                    ],
                  ),
                ),
             
                  ThemeHelper().gap(context, 0.01),
             
                Container(
                  decoration:ThemeHelper().containerDecoration2(),
                  padding:ThemeHelper().widgetPadding(horizontal:15.0,vertical:10.0),
                  child: Row(
                    mainAxisAlignment:MainAxisAlignment.spaceBetween,
                    children: [
                      const MediumText(text: "Genotype"),
                      Row(
                        children: [
                          MediumText(text: state.medicalDetails.genotype),
                          const SizedBox(width:10.0),
                          IconButton(onPressed:(){
                                        Navigator.push(context,MaterialPageRoute(builder:(context) => UpdateMedicalDetails(editTerm: "genotype", medicalDetails: state.medicalDetails)));
                          },icon:Icon(Icons.edit,color:Constants().primaryBackground,size:20.0))
                        ],
                      )
                    ],
                  ),
                ),
             
                
             
              ],
             ),
           )
            ],
          
          );
            }else{
              return const SizedBox();
            }
           },
           listener:(context,state){
            if(state is GettingMedicalDetailsError){
              ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
            }

           }
        ),
      )

    );
  }
}