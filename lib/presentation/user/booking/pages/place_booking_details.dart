
import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/user_circular_image.dart';
import 'package:degesh/common/widgets/user_mediumname.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/booking.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';


class PlacedBookingDetails extends StatefulWidget {
  final Booking booking;
  final AppUser staffUserDetails;
  final AppUser user;
  final Organization provider;
  final Staff staff;

  const PlacedBookingDetails({super.key,required this.booking,required this.provider,required this.staff,required this.staffUserDetails,required this.user});

  @override
  State<PlacedBookingDetails> createState() => _PlacedBookingDetailsState(booking,staffUserDetails,user,provider,staff);
}

class _PlacedBookingDetailsState extends State<PlacedBookingDetails> {
   Booking booking;
   AppUser staffUserDetails;
  AppUser user;
  Organization provider;
  Staff staff;
  _PlacedBookingDetailsState(this.booking,this.staffUserDetails,this.user,this.provider,this.staff);
 
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: staffUserDetails.name == "" ? MediumText(text: "${provider.name} booking") : MediumText(text: "${staffUserDetails.title} ${staffUserDetails.name} booking"),
      ),

      body: SafeArea(
       child: ListView(
        children: [
          ThemeHelper().gap(context, 0.005),
          Container(
            decoration: ThemeHelper().containerDecoration(),
            padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              
              children: [
                const MediumText(text: "Booking Details"),
                GestureDetector(
                  onTap: (){
                   // Navigator.push(context,MaterialPageRoute(builder: (context) => UserBookingAppointments(bookingId: booking!["booking_id"]))) ; 
                    },
                  child: Container(
                    decoration:ThemeHelper().containerDecoration3(),
                    padding: EdgeInsets.symmetric(horizontal: 10.0,vertical: 5.0),
                    child: Column(
                      children: [
                        Icon(Icons.calendar_month,color:Constants().primaryBackground,size:18.0),
                        const MediumText(text: "Appointments")
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          ThemeHelper().gap(context, 0.005),
          Container(
            decoration: ThemeHelper().containerDecoration(),
            padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 15),
            child: Row(
             // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width:MediaQuery.of(context).size.width * 0.4,
                  child:staffUserDetails.image == "no image" ? CachedNetworkImage(
                                  imageUrl: provider.logo,
                                  imageBuilder: (context,userImage){
                                    return CircleAvatar(
                                      radius:30.0,
                                      backgroundImage: userImage,
                                    );
                                  },
                                  ) : UserCircularImage(id:booking.staffId),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    staffUserDetails.name == "" ? MediumText(text: provider.name) : UserMediumName(id: booking.staffId),
                     booking.specialization == "" ? SmallText(text: provider.specialization) : SmallText(text: booking.specialization),
                     booking.status == "pending" ? Row(
                                      children: [
                                        SmallText(text: "status"),
                                        const SizedBox(width:10.0),
                                        Text("Pending",style:TextStyle(fontFamily: Constants().font,color:Colors.red,fontWeight:FontWeight.bold,fontSize:11.0))
                                      ],
                                    ) : Row(
                                      children: [
                                               SmallText(text: "status"),
                                        const SizedBox(width:10.0),
                                        Text(booking.status,style:TextStyle(fontFamily: Constants().font,color:Colors.green,fontWeight:FontWeight.bold))
                                      ],
                                    )
                  ],
                )
              ],
            ),
          ),

          ThemeHelper().gap(context, 0.005),
          Container(
            decoration: ThemeHelper().containerDecoration(),
            padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 15),
            child: Column(
              children: [
                const Row(
                  children: [
                    MediumText(text: "Description"),
                   
                  ],
                ),

                 ThemeHelper().gap(context,0.01),
                    Row(
                      children: [
                        Expanded(
                          child: SmallText(text: booking.description),
                        )
                      ],
                    )
              ],
            ),
          ),

          ThemeHelper().gap(context, 0.005),

          Container(
            decoration: ThemeHelper().containerDecoration(),
            padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 15),
            child: Column(
              children: [
                const Row(
                  children: [
                    MediumText(text: "Symptoms")
                  ],
                ),
                ThemeHelper().gap(context, 0.01),
                Row(
                  children: [
                    Expanded(child: SmallText(text: booking.symptoms))
                  ],
                )
              ],
            ),
          ),

          ThemeHelper().gap(context, 0.005),

          booking.scheduleId != "" ? Container(
            height: MediaQuery.of(context).size.height * 0.2,
            decoration: ThemeHelper().containerDecoration(),
            padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 15),
            child: Column(
              children: [
                const Row(
                  children: [
                    MediumText(text: "Appointment Days")
                  ],
                ),

                ThemeHelper().gap(context, 0.01),

                Expanded(child: StreamBuilder(
                  stream: FirebaseFirestore.instance.collection("schedules").where("schedule_id",isEqualTo: booking.scheduleId).snapshots(),
                  builder: (context,AsyncSnapshot<QuerySnapshot>streamData){
                    if(streamData.hasData){
                      return ListView.builder(
                        shrinkWrap: true,
                        itemCount: streamData.data!.docs.length,
                        itemBuilder: (context,index){
                          final DocumentSnapshot schedule = streamData.data!.docs[index];
                          return Row(
                            children: [
                              MediumText(text: schedule["day"])
                            ],
                          );
                        }
                        );
                    }else{
                      return const SizedBox();
                    }
                  },
                ))
              ],
            ),
          ) : const SizedBox()
        
        ],
       ),
      ),
    );
  }
}