import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';

class UserCircularImage extends StatefulWidget {
  final String id;
  const UserCircularImage({super.key,required this.id});

  @override
  State<UserCircularImage> createState() => _UserCircularImageState(id);
}

class _UserCircularImageState extends State<UserCircularImage> {
  String? id;
  _UserCircularImageState(this.id);
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
                                  stream:FirebaseFirestore.instance.collection("users").where("uid",isEqualTo: id).snapshots(),
                                  builder:(context,AsyncSnapshot<QuerySnapshot>userData){
                                    if(userData.hasData){
                                      final DocumentSnapshot user = userData.data!.docs[0];
                                       if(user["image"] == "no image"){
                                        return const CircleAvatar(
                                          radius:20.0,
                                          child: Icon(Icons.person),);
                                       }else{
                                          return CachedNetworkImage(
                                  imageUrl: user["image"],
                                  imageBuilder: (context,userImage){
                                    return CircleAvatar(
                                      radius:20.0,
                                      backgroundImage: userImage,
                                    );
                                  },
                                  );
                                       }
                                    }else{
                                      return const SizedBox();
                                    }
                                  }
                                );
  }
}