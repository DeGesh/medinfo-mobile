
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/user/dashboard/pages/booking_activation_notification.dart';
import 'package:degesh/presentation/user/dashboard/pages/invite_notification.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UserNotifications extends StatefulWidget {
  const UserNotifications({super.key});

  @override
  State<UserNotifications> createState() => _UserNotificationsState();
}

class _UserNotificationsState extends State<UserNotifications> {
 CollectionReference notifications = FirebaseFirestore.instance.collection("user_notifications");

  @override
  void initState() {
    super.initState();
    
  
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: const MediumText(text: "Notifications"),
        centerTitle: true,
      ),

      body:StreamBuilder(
        stream:notifications.where("user_id",isEqualTo:context.read<AuthBloc>().appUser.uid).orderBy("notification_id",descending:true).snapshots(),
        builder:(context,AsyncSnapshot<QuerySnapshot> notificationStreams){
          if(notificationStreams.hasData){
            if(notificationStreams.data!.docs.isNotEmpty){
              return ListView.builder(
                itemCount:notificationStreams.data!.docs.length,
                itemBuilder:(context,index){
                  final DocumentSnapshot notification = notificationStreams.data!.docs[index];
                 
                  if(notification["notification_type"] == "booking_activation"){
                    return GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder:(context) => BookingActivationNotification(bookingId: notification["booking_id"],notificationId: notification["notification_id"],)));
                      },
                      child: Container(
                        margin: const EdgeInsets.only(top:10.0,bottom:10.0),
                        decoration: ThemeHelper().containerDecoration2(),
                        padding:ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                
                       child: ListTile(
                        leading: CircleAvatar(
                          child: Icon(Icons.calendar_view_month_rounded),
                        ),
                        title: MediumText(text: "Booking Activation"),
                        subtitle: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: 
                                  SmallText(text: "${notification["message"]}")
                                )
                              ],
                            ),
                            const SizedBox(height:10.0),
                            Row(
                              children: [
                                Expanded(child: Text("Click to make payment",style:TextStyle(color:Colors.blue,fontWeight:FontWeight.bold,fontFamily: Constants().font)))
                              ],
                            )
                          ],
                        ),
                       ),
                    ));
                  }else if(notification["notification_type"] == "invite"){
                    return GestureDetector(
                      onTap:(){
                        Navigator.push(context,MaterialPageRoute(builder:(context) => InviteNotification(notification: notification)));
                      },
                      child: Container(
                        decoration: ThemeHelper().containerDecoration(),
                        padding:ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                        margin:const EdgeInsets.only(bottom:10.0,top:10) ,    
                        child: ListTile(
                          leading: const CircleAvatar(child:Icon(Icons.insert_invitation)
                          ),
                          title: const MediumText(text: "Invite"),
                          subtitle: Column(
                            children: [
                              SmallText(text: "${notification["message"]}"),
                                Row(
                              children: [
                                Expanded(child: Text("Click to view invite details",style:TextStyle(color:Colors.blue,fontWeight:FontWeight.bold,fontFamily: Constants().font)))
                              ],
                            )
                            ],
                          ),
                        ),                 
                        ),
                    );
                  }else {
                    return const SizedBox();
                  }
                }
              );
            }else{
              return Container(
                margin: EdgeInsets.only(top:MediaQuery.of(context).size.height * 0.4),
                child: const Center(
                  child: MediumText(text: "No Notifications"),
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