import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';

class StaffMiniDisplay extends StatefulWidget {
  final String staffId;
  const StaffMiniDisplay({super.key,required this.staffId});

  @override
  State<StaffMiniDisplay> createState() => _StaffMiniDisplayState(staffId);
}


class _StaffMiniDisplayState extends State<StaffMiniDisplay> {
  String? staffId;
  _StaffMiniDisplayState(this.staffId);
  @override
  void initState() {
    super.initState();
    
  }


  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseFirestore.instance.collection("users").where("uid",isEqualTo: staffId!).snapshots(),
       builder: (context,AsyncSnapshot<QuerySnapshot>userStream){
        if(userStream.hasData){
          final DocumentSnapshot staff = userStream.data!.docs[0];
          return ListTile(
      leading: SizedBox(
        width:MediaQuery.of(context).size.width * 0.2,
        child:staff["image"] != "no image" ?  
          
            CachedNetworkImage(
              imageUrl: staff["image"],
              imageBuilder: (context,staffImage){
                return CircleAvatar(
                  radius:28.0,
                  backgroundImage: staffImage);
              },
              )
           
           : const CircleAvatar(child: Icon(Icons.person),)  
      ),

      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MediumText(text: staff["name"].toUpperCase()),
          MediumText(text: staff["position"])
        ],
      ),
      subtitle: SmallText(text: staff["email"]),
    );
        }else{
          return const SizedBox();
        }
       }
       );
  }
}