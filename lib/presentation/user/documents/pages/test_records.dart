
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/user/documents/blocs/user_medical_test_results_bloc.dart';
import 'package:degesh/presentation/user/documents/pages/add_test_record.dart';
import 'package:degesh/presentation/user/documents/pages/user_test_result.dart';
import 'package:degesh/presentation/user/documents/states/user_medical_test_results_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class UserTestRecords extends StatefulWidget {
  const UserTestRecords({super.key});

  @override
  State<UserTestRecords> createState() => _UserTestRecordsState();
}

class _UserTestRecordsState extends State<UserTestRecords> {
  AppUser? user;


 @override
 initState(){
  super.initState();
  final authBloc = context.read<AuthBloc>();
  setState(() {
    user = authBloc.appUser;
  });
  final userMedicalTestResultsBloc = context.read<UserMedicalTestResultsBloc>();
  userMedicalTestResultsBloc.getTestResults(user!.uid);
 }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: const MediumText(text:"Test Results"),
        centerTitle: true,
      ),

      body:Container(
        padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.01),
        child: ListView(
          children: [
         const SizedBox(height:5.0),

            Container(
            decoration: ThemeHelper().containerDecoration2(),
            padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
            child: Column(children: [
             const  Row(
                children: [
                  Expanded(child:SmallText(text: "A record of your medical test results"))
                ],
              ),
            ThemeHelper().gap(context,0.015),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap:(){
                      Navigator.push(context,MaterialPageRoute(builder:(context) => AddTestRecord(user:user!)));
                    },
                    child:Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5.0,vertical: 4.0),
                      decoration: BoxDecoration(
                        border:Border.all(color:Constants().primaryBackground),
                        borderRadius:BorderRadius.circular(8.0),
                        color:const Color(0xFFFFFFFF),
                        boxShadow:const [
                          BoxShadow(color:Colors.grey,blurRadius:2,offset:Offset(0,2)),
                           BoxShadow(color:Colors.grey,blurRadius:2,offset:Offset(2,0))
                        ]
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.add,color:Constants().primaryBackground,size:20.0),
                          const MediumText(text: "Add Test")
                        ],
                      ),
                    )
                  )
                ],
              )
            ],
            
            ),
          ),
           const SizedBox(height: 5.0),

           BlocBuilder<UserMedicalTestResultsBloc,UserMedicalTestResultsStates>(builder:(context,state){
            if(state is GettingUserMedicalTestResults){
              return const SizedBox();
            }else if(state is GetUserMedicalTestResultsError){
               return Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: Row(
                    children: [
                      Expanded(child: MediumText(text: state.message))
                    ],
                  ),
               );
            }else if(state is GetUserMedicalTestResultsSuccess){
              return Column(
                     children: state.testResults.map((record){
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.01,vertical: 2.5 ),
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
                                     Navigator.push(context,MaterialPageRoute(builder:(context) => UserTestResult(record:record,documentType: "Test Result")));
                               },icon: const Icon(Icons.visibility,size:20.0)),
          
                             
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