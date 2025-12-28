
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/user/documents/blocs/user_medical_records_bloc.dart';
import 'package:degesh/presentation/user/documents/pages/add_medical_record.dart';
import 'package:degesh/presentation/user/documents/pages/user_medical_record.dart';
import 'package:degesh/presentation/user/documents/states/user_medical_records_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserMedicalRecords extends StatefulWidget {
  const UserMedicalRecords({super.key});

  @override
  State<UserMedicalRecords> createState() => _UserMedicalRecordsState();
}

class _UserMedicalRecordsState extends State<UserMedicalRecords> {
AppUser? user;


 @override
 initState(){
  super.initState();
  final authBloc = context.read<AuthBloc>();
  setState(() {
    user = authBloc.appUser;
  });
  final userMedicalRecordsBloc = context.read<UserMedicalRecordsBloc>();
  userMedicalRecordsBloc.getUserMedicalRecords(user!.uid);
 }
 
 
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        centerTitle: true,
     
        title:const MediumText(text: "Medical Records")
      ),



      body:ListView(
        children: [
          ThemeHelper().gap(context, 0.015),

          Container(
            decoration: ThemeHelper().containerDecoration2(),
            padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
            child: Column(children: [
             const  Row(
                children: [
                  Expanded(child:SmallText(text: "A record of your medical history from previous or current health appointments,treatments"))
                ],
              ),
            ThemeHelper().gap(context,0.015),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap:(){
                      Navigator.push(context,MaterialPageRoute(builder:(context) => AddMedicalRecord(user:user!)));
                    },
                    child:Container(
                     
                      padding: const EdgeInsets.symmetric(horizontal: 5.0,vertical: 4.0),
                      decoration: BoxDecoration(
                        borderRadius:BorderRadius.circular(8.0),
                        border:Border.all(color:Constants().primaryBackground),
                        color:const Color(0xFFFFFFFF),
                        boxShadow:const [
                          BoxShadow(color:Colors.grey,blurRadius:2,offset:Offset(0,2)),
                           BoxShadow(color:Colors.grey,blurRadius:2,offset:Offset(2,0))
                        ]
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.add,color:Constants().primaryBackground,size: 20.0),
                          const MediumText(text: "Add Record")
                        ],
                      ),
                    )
                  )
                ],
              )
            ],
            
            ),
          ),
          const SizedBox(height:5.0),


          BlocBuilder<UserMedicalRecordsBloc,UserMedicalRecordsStates>(
            builder:(context,state){
              if(state is GettingUserMedicalRecords){
                return const SizedBox();
              }else if(state is GetUserMedicalRecordsError){
                return Row(
                  children: [
                    Expanded(child: MediumText(text: state.message))
                  ],
                );
              }else if(state is GetUserMedicalRecordsSuccess){
                return Column(
                     children: state.records
                     .map((record){
                      return Container(
                        margin: EdgeInsets.only(bottom:5.0),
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
                                Navigator.push(context,MaterialPageRoute(builder:(context) => UserMedicalRecord(record:record,documentType: "Medical Record")));
                               },icon: const Icon(Icons.visibility,size: 20.0)),
                                
                              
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
            }
          )

         
        ],
      ),

      
    );
  }
}