
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/user_mediumname.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/user/documents/blocs/user_prescription_bloc.dart';
import 'package:degesh/presentation/user/documents/pages/add_prescription.dart';
import 'package:degesh/presentation/user/documents/pages/user_prescription.dart';
import 'package:degesh/presentation/user/documents/states/user_prescription_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class Prescriptions extends StatefulWidget {
  const Prescriptions({super.key});

  @override
  State<Prescriptions> createState() => _PrescriptionsState();
}

class _PrescriptionsState extends State<Prescriptions> {
  AppUser? user;

   @override
   initState(){
    super.initState();
    final authBloc = context.read<AuthBloc>();
    setState(() {
      user = authBloc.appUser;
    });
    final userPrescriptionBloc = context.read<UserPrescriptionBloc>();
    userPrescriptionBloc.getPrescriptions(user!.uid);

   }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        centerTitle: true,
        title:MediumText(text: "Prescriptions")
      ),
      body:SafeArea(
        child: ListView(
          children: [
            const SizedBox(height:5.0),
            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SmallText(text: "Prescription Records"),
                  GestureDetector(
                    onTap:(){
                      Navigator.push(context,MaterialPageRoute(builder:(context) => AddPrescription(user:user!)));
                    },
                    child: Container(
                      padding:const EdgeInsets.symmetric(horizontal: 5.0,vertical: 5.0),
                      decoration: BoxDecoration(
                        border:Border.all(color:Constants().primaryBackground),
                        color:const Color(0xFFFFFFFF),
                        borderRadius:BorderRadius.circular(6),
                        boxShadow: const [
                          BoxShadow(color:Colors.grey,blurRadius: 2,offset:Offset(0, 2)),
                          BoxShadow(color:Colors.grey,blurRadius: 2,offset:Offset(2,0))
                        ]
                      ),
                      child: Row(
                        children: [
                          MediumText(text: "Add"),
                          Icon(Icons.add,color:Constants().primaryBackground,size:20.0)
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(
              height: 5.0,
            ),

            BlocBuilder<UserPrescriptionBloc,UserPrescriptionStates>(
              builder: (context,state){
                if(state is GettingUserPrescription){
                  return const SizedBox();
                }else if(state is GetUserPrescriptionError){
                 return Padding(
                 padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03,vertical: 20.0),
                 child: Row(
                    children: [
                      Expanded(child: MediumText(text: state.message))
                    ],
                  ),
               );
                }else if(state is GetUserPrescriptionSuccess){
                   return Column(
                      children: state.prescriptions.map((prescription){
                        return Container(
                          margin: EdgeInsets.only(bottom:5.0),
                          width:double.maxFinite,
                          decoration: ThemeHelper().containerDecoration(),
                          padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                   MediumText(text: "created by:"),
                                   UserMediumName(id: prescription.author),
                              
                                   const SizedBox(height:5.0),
                              
                                   MediumText(text : "Date: ${prescription.date}" ),
                                   MediumText(text: "Time : ${prescription.time}")
                                ],
                              ),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  IconButton(onPressed: (){
                                    Navigator.push(context,MaterialPageRoute(builder:(context) => UserPrescription(prescription: prescription)));
                                  }, icon: Icon(Icons.visibility,size:20.0)),

                             /*  prescription["author"] != provider.userId ? const SizedBox() :    IconButton(onPressed: () async{
                                var steps = await FirebaseFirestore.instance.collection("prescription_steps").where("prescription_id",isEqualTo: prescription["id"]).get();
                                for(var step in steps.docs){
                                  await FirebaseFirestore.instance.collection("prescription_steps").doc(step["id"]).delete();
                                }
                                await FirebaseFirestore.instance.collection("prescriptions").doc(prescription["id"]).delete();
                               },icon:Icon(Icons.cancel,color:Colors.red,size:20.0))*/
                                ],
                              )
                            ],
                          ),
                        );
                      }).toList(),
                    );
                }else {
                  return const SizedBox();
                }
              })

           
          ],
        ),
      )
    );
  }
}