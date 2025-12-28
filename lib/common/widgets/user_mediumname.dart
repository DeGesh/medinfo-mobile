import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';

class UserMediumName extends StatefulWidget {
  final String id;
  const UserMediumName({super.key,required this.id});

  @override
  State<UserMediumName> createState() => _UserMediumNameState(id);
}

class _UserMediumNameState extends State<UserMediumName> {
  String? id;
  _UserMediumNameState(this.id);
 
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
          stream:FirebaseFirestore.instance.collection("users").where("uid",isEqualTo: id!).snapshots(),
          builder:(context,AsyncSnapshot<QuerySnapshot>userStream){
            if(userStream.hasData){
              final DocumentSnapshot user = userStream.data!.docs[0];
              return MediumText(text: "${user["title"]} ${user["name"].toUpperCase()}");
            }else{
              return const SizedBox();
            }
          }
        );
  }
}