import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/user_mediumname.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/booking.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/director/bookings/blocs/booked_user_details_bloc.dart';
import 'package:degesh/presentation/director/bookings/pages/booking_appointment_setup.dart';
import 'package:degesh/presentation/director/bookings/states/booked_user_details_states.dart';
import 'package:degesh/presentation/director/chats/userchat/pages/staff_personal_chat.dart';
import 'package:degesh/presentation/user/booking/pages/user_booking_appointments.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:google_fonts/google_fonts.dart';

class OrganizationBookedDetails extends StatefulWidget {
  final Booking booking;
  const OrganizationBookedDetails({super.key,required this.booking});

  @override
  State<OrganizationBookedDetails> createState() => _OrganizationBookedDetailsState(booking);
}

class _OrganizationBookedDetailsState extends State<OrganizationBookedDetails> {
  Booking? booking;
  _OrganizationBookedDetailsState(this.booking);


  @override
  void initState() {
    super.initState();
    context.read<BookedUserDetailsBloc>().getBookedUserDetails(booking!.userId, booking!.staffId);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
           title: Row(
          children: [
            UserMediumName(id: booking!.userId),
           const  MediumText(text: " Booking")
          ],
           )
      ),

      body:SafeArea(
        child: ListView(
          children: [
             ThemeHelper().gap(context, 0.01),
          Container(
            decoration: ThemeHelper().containerDecoration(),
            padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              
              children: [
                const MediumText(text: "Booking Details"),
                GestureDetector(
                  onTap: (){
                    Navigator.push(context,MaterialPageRoute(builder: (context) => UserBookingAppointments(bookingId: booking!.id))) ;
                     },
                  child: Column(
                    children: [
                      Image(image:AssetImage(AppImages.bookingIcon),width:20.0),
                      const MediumText(text: "Appointments")
                    ],
                  ),
                )
              ],
            ),
          ),



           booking!.status == "pending" ? SizedBox(
            child: context.read<AuthBloc>().appUser.usertype != "Organization" ? const SizedBox() : Container(
         padding:ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
         decoration: ThemeHelper().containerDecoration(),
        child: booking!.amount == 0 ? Row(
          children: [
           SizedBox(
            width:MediaQuery.of(context).size .width * 0.7,
            child: const Row(
              children: [
                Expanded(
                  child: SmallText(text: "Click on the action icon to set up the booking amount and  booking date after conversing with the Client. Note the booking becomes active once the client makes payment on the agreed fee"),
                )
              ],
            ),
           ),

         BlocBuilder<BookedUserDetailsBloc,BookedUserDetailsStates>(builder:(context,state){
          if(state is GetBookedUserDetailsSuccess){
             return IconButton(icon:Icon(Icons.edit,color:Constants().primaryBackground),onPressed:(){
            Navigator.push(context, MaterialPageRoute(builder:(context) => BookingAppointmentSetup(booking: booking!,userDetails: state.user)));
           });
          }else{
            return const SizedBox();
          }
         })

          ],
        ) : Row(
          children: [
            Expanded(
              child: SmallText(text:"The booking amount and appointment dates has been set, the patient is yet to acknowledge the deduction of \$${booking!.amount} from his wallet"),
            )
          ],
        )
       ),
          ) :  const SizedBox(),
            ThemeHelper().gap(context, 0.004),

            BlocBuilder<BookedUserDetailsBloc,BookedUserDetailsStates>(builder: (context,state){
              if(state is GetBookedUserDetailsSuccess){
                return  Container(
            decoration: ThemeHelper().containerDecoration(),
            padding: ThemeHelper().widgetPadding(horizontal: 5, vertical: 15),
            child: Column(
              children: [
                Row(
                 // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width:MediaQuery.of(context).size.width * 0.2,
                      child: state.staffUser.image == "" ? CircleAvatar(child:Icon(Icons.person,size:30.0),radius:30.0) : CachedNetworkImage(
                        imageUrl: state.staffUser.image,
                        imageBuilder: (context,bookingImage){
                          return CircleAvatar(
                            radius: 30,
                            backgroundImage: bookingImage,
                          );
                        },
                        )
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                       state.staffUser.name == "" ? MediumText(text: "No staff assigned") : UserMediumName(id: booking!.staffId),
                        MediumText(text: booking!.date.toUpperCase()),
                        booking!.amount != 0 ? SmallText(text: "Booking Fee : ${booking!.amount}") : const SizedBox(),
                        SmallText(text: booking!.specialization),
                         booking!.status == "pending" ? Row(
                                          children: [
                                            const SmallText(text: "status"),
                                            const SizedBox(width:10.0),
                                            Text("Pending",style:GoogleFonts.nunitoSans(color:Colors.red,fontWeight:FontWeight.bold,fontSize:10.0))
                                          ],
                                        ) : Row(
                                          children: [
                                                   const SmallText(text: "status"),
                                            const SizedBox(width:10.0),
                                            Text(booking!.status,style:GoogleFonts.nunitoSans(color:Colors.green,fontWeight:FontWeight.bold,fontSize:10.0))
                                          ],
                                        ),
                
                                
                      ],
                    )
                  ],
                ),
                const SizedBox(height:10.0),
              ],
            ),
          );
              }else{
                return const SizedBox();
              }
            }),

            BlocBuilder<BookedUserDetailsBloc,BookedUserDetailsStates>(
              builder: (context,state){
                if(state is GetBookedUserDetailsSuccess){
                  return Container(
            decoration: ThemeHelper().containerDecoration(),
            padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 15),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      width:MediaQuery.of(context).size.width * 0.2,
                      child: state.user.image == "no image" ? CircleAvatar(child:Icon(Icons.person)) : CachedNetworkImage(
                        imageUrl: state.user.image,
                        imageBuilder: (context,bookingImage){
                          return CircleAvatar(
                            radius: 40,
                            backgroundImage: bookingImage,
                          );
                        },
                        ),
                    ),

                      const SizedBox(width:5.0),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                        MediumText(text: "Name : ${state.user.name}"),
                        MediumText(text: "phone : ${state.user.phone}"),
                         state.user.city.length > 40 ?  MediumText(text: "city : ${state.user.city.substring(0,35)}....") :  MediumText(text: "city : ${state.user.city}"),
                          MediumText(text: "State : ${state.user.state}"),
                        MediumText(text: "${state.user.country}"),
                        const SizedBox(height:10.0),

                          
                context.read<AuthBloc>().appUser.usertype != "Organization" ? const SizedBox() :   Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap:() async{
                          await FlutterPhoneDirectCaller.callNumber(state.user.phone);
                        },
                        child: Container(
                          padding: ThemeHelper().widgetPadding(horizontal: 7, vertical: 6),
                          decoration:BoxDecoration(
                            borderRadius:BorderRadius.circular(10.0),
                            color:Colors.purple,
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.call,color:Color(0xFFFFFFFF),size: 20),
                              //SizedBox(width:10.0),
                              //LightText(text: 'Call')
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(width:30.0),

                       GestureDetector(
                        onTap: (){
                           Navigator.push(context,MaterialPageRoute(builder:(context) => StaffPersonalChat(chatUser: {"user_id" : state.user.uid},)));
                        },
                        child: Container(
                          padding: ThemeHelper().widgetPadding(horizontal: 7, vertical: 6),
                          decoration:BoxDecoration(
                            borderRadius:BorderRadius.circular(10.0),
                            color:Constants().primaryBackground,
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.message,color:Color(0xFFFFFFFF),size:20.0),
                              //SizedBox(width:10.0),
                              //LightText(text: 'Message')
                            ],
                          ),
                        ),
                      ),
                    ])
                        ],
                      )
                  ],
                ),
              ],
            ),
        );
                }else{
                  return const SizedBox();
                }
              }
              ),


                ThemeHelper().gap(context, 0.004),
          Container(
            decoration: ThemeHelper().containerDecoration(),
            padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 15),
            child: Column(
              children: [
                const Row(
                  children: [
                    Expanded(child: MediumText(text: "Description")),
                   
                  ],
                ),

                 ThemeHelper().gap(context,0.01),
                    Row(
                      children: [
                        Expanded(
                          child: SmallText(text: booking!.description),
                        )
                      ],
                    )
              ],
            ),
          ),

          ThemeHelper().gap(context, 0.004),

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
                    Expanded(child: SmallText(text: booking!.symptoms))
                  ],
                )
              ],
            ),
          ),

            ThemeHelper().gap(context, 0.004),

          booking!.scheduleId != "" ? Container(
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
                  stream: FirebaseFirestore.instance.collection("schedules").where("schedule_id",isEqualTo: booking!.scheduleId).snapshots(),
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
      )
    );
  }
}