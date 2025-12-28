
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';

class UserSmallName extends StatefulWidget {
  final String id;
  const UserSmallName({super.key,required this.id});

  @override
  State<UserSmallName> createState() => _UserSmallNameState(id);
}

class _UserSmallNameState extends State<UserSmallName> {
  String? id;
  _UserSmallNameState(this.id);
 
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
          stream:FirebaseFirestore.instance.collection("users").where("uid",isEqualTo: id!).snapshots(),
          builder:(context,AsyncSnapshot<QuerySnapshot>userStream){
            if(userStream.hasData){
              final DocumentSnapshot user = userStream.data!.docs[0];
              return SmallText(text: "${user["title"]} ${user["name"].toUpperCase()}");
            }else{
              return const SizedBox();
            }
          }
        );
  }
}