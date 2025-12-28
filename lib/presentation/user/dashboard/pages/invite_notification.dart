import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class InviteNotification extends StatefulWidget {
  final DocumentSnapshot notification;
  const InviteNotification({super.key,required this.notification});

  @override
  State<InviteNotification> createState() => _InviteNotificationState(notification);
}

class _InviteNotificationState extends State<InviteNotification> {
   DocumentSnapshot? notification;
   _InviteNotificationState(this.notification);
   CollectionReference organization = FirebaseFirestore.instance.collection("organizations");
   List services = [];
   bool loadPage = false;
   DocumentSnapshot? director;


   getServices() async{
    var servicesData = await FirebaseFirestore.instance.collection("services").where("organization_id",isEqualTo: notification!["organization_id"]).get();
    var orgDetails = await FirebaseFirestore.instance.collection("organizations").where("organization_id",isEqualTo: notification!["organization_id"]).get();
    var directorData = await FirebaseFirestore.instance.collection("users").doc(orgDetails.docs[0]["director_id"]).get();
    setState(() {
        for(var service in servicesData.docs){
      services.add(service);
    }
    director = directorData;
    loadPage = true;
    });
   }

   @override
   void initState() {
    super.initState();

    getServices();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        backgroundColor: const Color(0xFFFFFFFF),
        title: const MediumText(text: "Invite Details"),
        centerTitle: true,
      ),

      body:StreamBuilder(
        stream:organization.where("organization_id",isEqualTo: notification!["organization_id"]).snapshots(),
        builder:(context,AsyncSnapshot<QuerySnapshot>organizationStream){
          if(organizationStream.hasData){
            if(organizationStream.data!.docs.isNotEmpty){
              final DocumentSnapshot organizatioDetail = organizationStream.data!.docs[0];
              return ListView(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top:10.0,bottom: 10.0),
                    padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
                    decoration: ThemeHelper().containerDecoration(),
                    child: Column(
                      children: [
                        CachedNetworkImage(
                          imageUrl: organizatioDetail["logo"],
                          imageBuilder: (context,logo){
                            return Container(
                              decoration:BoxDecoration(
                                shape: BoxShape.circle,
                                border:Border.all(color:Constants().primaryBackground,width:3.0)
                              ),
                              child: CircleAvatar(
                                backgroundImage: logo,
                                radius: 80.0,
                              ),
                            );
                          },
                          ),
                          MediumText(text: organizatioDetail["name"]),
                          SmallText(text: organizatioDetail["address"]),
                          MediumText(text: organizatioDetail["city"]),
                           MediumText(text: organizatioDetail["state"]),
                            MediumText(text: organizatioDetail["country"])
                      ],
                    ),
                  ),

                loadPage == false ? const SizedBox() :  Container(
                    decoration: ThemeHelper().containerDecoration(),
                    padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                    margin: const EdgeInsets.only(bottom:10.0),
                    child: Column(
                      children: [
                       const MediumText(text: "Director Details"),
                        MediumText(text: "Name : ${director!["name"]}"),
                         MediumText(text: "Phone : ${director!["phone"]}"),
                          MediumText(text: "Email : ${director!["email"]}"),
                      ],
                    ),
                  ),

                loadPage == false ? const SizedBox() :  Container(
                    margin: const EdgeInsets.only(bottom: 10.0),
                    decoration: ThemeHelper().containerDecoration(),
                    padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                    child: const MediumText(text: "Services"),
                  ),

                 loadPage == false ? const SizedBox() :   Column(
                    children: services.map((service){
                      return Container(
                        decoration: ThemeHelper().containerDecoration(),
                        padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                        margin: const EdgeInsets.only(bottom:10.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CachedNetworkImage(imageUrl: service["image"],
                                imageBuilder: (context,serviceImage){
                                  return Container(
                                    width:100.0,
                                    height: 100.0,
                                    decoration: BoxDecoration(
                                      borderRadius:BorderRadius.circular(10.0),
                                      image:DecorationImage(image:serviceImage,fit:BoxFit.cover)
                                    ),
                                  );
                                },
                                ),
                                MediumText(text: "${service["name"].toUpperCase()}")
                              ],
                            ),
                            SizedBox(
                              width:MediaQuery.of(context).size.width * 0.5,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: SmallText(text: "${service["description"]}"),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      );
                    }).toList(),
                  ),

                  notification!["status"] == "pending" ? Container(
                    decoration: ThemeHelper().containerDecoration(),
                    padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          style:ElevatedButton.styleFrom(
                            backgroundColor: Constants().primaryBackground
                          ),
                          onPressed: ()async{
                            var patientId = DateTime.now().millisecondsSinceEpoch.toString();
                            await FirebaseFirestore.instance.collection("patients").doc(patientId).set({
                              "patient_id" : patientId,
                              "name" : context.read<AuthBloc>().appUser.name,
                              "city" : context.read<AuthBloc>().appUser.city,
                              "country" : context.read<AuthBloc>().appUser.country,
                              "user_id" : context.read<AuthBloc>().appUser.uid,
                              "image" : context.read<AuthBloc>().appUser.image,
                              "organization_id" : notification!["organization_id"]
                            });
                              await FirebaseFirestore.instance.collection("user_notifications").doc(notification!["notification_id"]).update({
                              "status" : "viewed"
                            });
                            var newNotification = await FirebaseFirestore.instance.collection("user_notifications").doc(notification!["notification_id"]).get();
                            setState(() {
                              notification = newNotification;
                            });
                          }, child: Text("Accept",style:TextStyle(color:const Color(0xFFFFFFFF),fontWeight:FontWeight.bold,fontFamily: Constants().font))),

                          const SizedBox(width:20.0),

                            ElevatedButton(
                          style:ElevatedButton.styleFrom(
                            backgroundColor: Colors.red
                          ),
                          onPressed: ()async{
                            await FirebaseFirestore.instance.collection("user_notifications").doc(notification!["notification_id"]).update({
                              "status" : "viewed"
                            });
                            var newNotification = await FirebaseFirestore.instance.collection("user_notifications").doc(notification!["notification_id"]).get();
                            setState(() {
                              notification = newNotification;
                            });
                          }, child: Text("Decline",style:TextStyle(color:const Color(0xFFFFFFFF),fontWeight:FontWeight.bold,fontFamily: Constants().font)))
                      ],
                    ),
                  ) : const SizedBox()
                ],
              );
            }else{
              return Container(
                margin:EdgeInsets.only(top:MediaQuery.of(context).size.height * 0.4),
                child: const Center(
                  child: MediumText(text: "No Data"),
                ),
              );
            }
          }else{
            return const SizedBox();
          }
        }
      )
    );
  }
}