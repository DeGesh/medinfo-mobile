
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';

class Support extends StatefulWidget {
  const Support({super.key});

  @override
  State<Support> createState() => _SupportState();
}

class _SupportState extends State<Support> {
  CollectionReference support = FirebaseFirestore.instance.collection("support");


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: const MediumText(text: "EMedInfo Support"),
        centerTitle: true,
      ),

      body:StreamBuilder(
        stream:support.snapshots(),
        builder:(context,AsyncSnapshot<QuerySnapshot>dataStream){
          if(dataStream.hasData){
            DocumentSnapshot data = dataStream.data!.docs[0];
            return Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              child:Column(
                children: [
                 Row(
                  children: [
                    Icon(Icons.phone,color:Constants().primaryBackground),
                    const SizedBox(width:30.0),
                    MediumText(text: data["phone"]),
                   
                  ],
                 ),


                  ThemeHelper().gap(context, 0.02),


                    Row(
                  children: [
                    Icon(Icons.email,color:Constants().primaryBackground),
                    const SizedBox(width:30.0),
                    MediumText(text: data["email"]),
                   
                  ],
                 )
                ],
              ) ,
            );
          }else{
            return const SizedBox();
          }
        }

      )
    );
  }
}