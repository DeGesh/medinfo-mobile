import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';

class PatientProfile extends StatefulWidget {
  final DocumentSnapshot user;
  const PatientProfile({super.key,required this.user});

  @override
  State<PatientProfile> createState() => _PatientProfileState(user);
}

class _PatientProfileState extends State<PatientProfile> {
  DocumentSnapshot? user;
  _PatientProfileState(this.user);
  var provider;
  bool isInvited = false;
  bool isLoading = false;

  sendInvite() async{
    if(isLoading == true){
      return false;
    }else{
      try{
        setState(() {
          isLoading = true;
        });

     var checkInvite = await FirebaseFirestore.instance.collection("user_notifications").where("notification_type",isEqualTo: "invite").where("user_id",isEqualTo: user!["uid"]).where("organization_id",isEqualTo: provider.organizationId).get();
    if(checkInvite.size == 0){
       var notificationId = DateTime.now().millisecondsSinceEpoch.toString();
       await FirebaseFirestore.instance.collection("user_notifications").doc(notificationId).set({
        "user_id" : user!["uid"],
        "organization_id" : provider.organizationId,
        "notification_type" : "invite",
        "notification_id" : notificationId,
        "status" : "pending",
        "message" : "${provider.organizationName} has send you an invite to view and  explore their services"
       });

        setState(() {
          isInvited = true;
        });

        ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("Invite sent successfully to ${user!["name"]}"));
    }


        setState(() {
          isLoading = false;
        });
      }catch(e){
        print(e.toString());
      }
    }
  }

  checkInvite() async{
    var checkInvite = await FirebaseFirestore.instance.collection("user_notifications").where("notification_type",isEqualTo: "invite").where("user_id",isEqualTo: user!["uid"]).where("organization_id",isEqualTo: provider.organizationId).get();
    if(checkInvite.size > 0){
      setState(() {
        isInvited = true;
      });
    }
  }


  @override
  initState(){
    super.initState();
    checkInvite();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: MediumText(text:user!["name"]),
        centerTitle: true,
      ),
      body:SafeArea(
        child: ListView(
          children: [
            Stack(
              children: [
                CachedNetworkImage(
                  imageUrl: user!["image"],
                  imageBuilder:(context, userImage){
                    return Container(
                      height: MediaQuery.of(context).size.height * 0.7,
                      width:double.maxFinite,
                      decoration:BoxDecoration(
                        image:DecorationImage(
                          image:userImage,
                          fit:BoxFit.cover
                        )
                      )
                    );
                  }
                  ),

                  Container(
                    width:double.maxFinite,
                    padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 15),
                    margin:EdgeInsets.only(top:MediaQuery.of(context).size.height * 0.6),
                    height:MediaQuery.of(context).size.height * 0.3,
                    decoration:const BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color:Colors.grey,
                          blurRadius: 3,
                          offset:Offset(0,2)
                        ),
                         BoxShadow(
                          color:Colors.grey,
                          blurRadius: 3,
                          offset:Offset(2,0)
                        )
                      ],
                      color:Color(0xFFFFFFFF),
                      borderRadius:BorderRadius.only(
                        topLeft: Radius.circular(30.0),
                        topRight: Radius.circular(30.0)
                      )
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        MediumText(text: "Name : ${user!["name"]}"),
                         MediumText(text: "Country : ${user!["country"]}"),
                          SmallText(text: "City : ${user!["city"]}"),
                          MediumText(text: "State/Province: ${user!["state"]}"),
                          isInvited == true ? const Row(
                             children: [
                              Expanded(child: SmallText(text: "You have already sent an invite to this user, you will be able to view his full profile once he accepts the invite"))
                             ],
                          ): BigButton(context, text: "Send Invite", pressed: (){
                            sendInvite();
                          }, isLoading: isLoading)
                      ],
                    ),
                  )
              ],
            )
          ],
        ),
      )
    );
  }
}