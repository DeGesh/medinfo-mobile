import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/user_circular_image.dart';
import 'package:degesh/common/widgets/user_mediumname.dart';
import 'package:degesh/data/models/booking.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/director/bookings/pages/organization_booked_details.dart';
import 'package:degesh/presentation/director/staffs/blocs/director_staff_booking_bloc.dart';
import 'package:degesh/presentation/director/staffs/states/director_staff_booking_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class StaffBookings extends StatefulWidget {
  final String? staffId;
  const StaffBookings({super.key,required this.staffId});

  @override
  State<StaffBookings> createState() => _StaffBookingsState(staffId);
}

class _StaffBookingsState extends State<StaffBookings> {
 String? staffId;
 _StaffBookingsState(this.staffId);
 CollectionReference bookings = FirebaseFirestore.instance.collection("bookings");
 dynamic filterValue = "Filter Bookings";
 bool displayDropdown = false;
 final TextEditingController dateController = TextEditingController();
 bool displayMainBookings = true;
 dynamic statusValue = "Select Status";


 getBookings() async{
  context.read<DirectorStaffBookingBloc>().getStaffBookings(staffId!);
 }


 displayBookingsByDate(){
 if(dateController.text.length >= 10){
  context.read<DirectorStaffBookingBloc>().searchBookingByDate(dateController.text);
 }
 }


 displayBookingsByStatus() {
  if(statusValue != "Select Status"){
   context.read<DirectorStaffBookingBloc>().searchBookingsByStatus(statusValue);
 }
 }


 @override
  initState(){
    super.initState();
    getBookings();
  }
 



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:MediumText(text: "Booking records"),
        centerTitle: true,
      ),

      body:BlocBuilder<DirectorStaffBookingBloc,DirectorStaffBookingStates>(
        builder: (context,state){
          if(state is GettingStaffBooking){
            return ThemeHelper().pageLoader();
          }else if(state is GetStaffBookingError){
            return ErrorPage(message: state.message);
          }else if(state is GetStaffBookingSuccess){
            if(state.staffBookings.isEmpty){
              return ErrorPage(message: "Staff has no booking record");
            }else{
              return SingleChildScrollView(
              physics: const ScrollPhysics(),
              child: ListView.builder(
                shrinkWrap:true,
                itemCount: state.staffBookings.length,
                itemBuilder:(context,index){
                  final Booking booking = state.staffBookings[index];
                  if(context.read<AuthBloc>().appUser.usertype == "Personal User"){
                    return GestureDetector(
                      child: Container(
                        decoration: ThemeHelper().containerDecoration(),
                        padding:ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                        child: ListTile(
                        
                        ),
                      ),
                    );
                  }else if(context.read<AuthBloc>().appUser.usertype == "Organization" || context.read<AuthBloc>().appUser.usertype == "Cordinator"){
                    return GestureDetector(
                            onTap:(){
                             // Navigator.push(context,MaterialPageRoute(builder:(context) => OrganizationBookedDetails(booking: booking)));
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 10.0),
                              decoration:ThemeHelper().containerDecoration(),
                              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                              child: ListTile(
                                leading: Container(
                                  width:MediaQuery.of(context).size.width * 0.15,
                                  child: UserCircularImage(id: booking.staffId),
                                ),
                                title:UserMediumName(id: booking.staffId),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        SmallText(text: booking.specialization)
                                      ],
                                    ),

                                      Row(
                                        children: [
                                           MediumText(text: "Booked by : "),
                                           UserMediumName(id: "${booking.userId}")
                                        ],
                                      ),
                                      MediumText(text: "Date : ${booking.date}") ,
                                    booking.status == "pending" ? Row(
                                      children: [
                                        SmallText(text: "status"),
                                        const SizedBox(width:10.0),
                                        Text("Pending",style:GoogleFonts.nunitoSans(color:Colors.red,fontWeight:FontWeight.bold))
                                      ],
                                    ) : Row(
                                      children: [
                                               SmallText(text: "status"),
                                        const SizedBox(width:10.0),
                                        Text(booking.status,style:GoogleFonts.nunitoSans(color:Colors.green,fontWeight:FontWeight.bold))
                                      ],
                                    )
                                  ],
                                ),
                                //trailing: booking["created"] == null ? MediumText(text: DateTime.now().toString()) : MediumText(text: DateTime.fromMillisecondsSinceEpoch(booking["created"] * 1000).toString()),
                              ),
                            ),
                          );
                  }else{
                    return Container();
                  }
                }
              ),
            );
            }
          }else if(state is GetSearchedBookings){
            if(state.searchedBookings.isEmpty){
              return ErrorPage(message: "Result not found");
            }else{
              return SingleChildScrollView(
              physics: const ScrollPhysics(),
              child: ListView.builder(
                shrinkWrap:true,
                itemCount: state.searchedBookings.length,
                itemBuilder:(context,index){
                  final Booking booking = state.searchedBookings[index];
                  if(context.read<AuthBloc>().appUser.usertype == "Personal User"){
                    return GestureDetector(
                      child: Container(
                        decoration: ThemeHelper().containerDecoration(),
                        padding:ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                        child: ListTile(
                        
                        ),
                      ),
                    );
                  }else if(context.read<AuthBloc>().appUser.usertype == "Organization" || context.read<AuthBloc>().appUser.usertype == "Cordinator"){
                    return GestureDetector(
                            onTap:(){
                             // Navigator.push(context,MaterialPageRoute(builder:(context) => OrganizationBookedDetails(booking: booking)));
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 10.0),
                              decoration:ThemeHelper().containerDecoration(),
                              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                              child: ListTile(
                                leading: Container(
                                  width:MediaQuery.of(context).size.width * 0.15,
                                  child: UserCircularImage(id: booking.staffId),
                                ),
                                title:UserMediumName(id: booking.staffId),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        SmallText(text: booking.specialization)
                                      ],
                                    ),

                                      Row(
                                        children: [
                                           MediumText(text: "Booked by : "),
                                           UserMediumName(id: "${booking.userId}")
                                        ],
                                      ),
                                      MediumText(text: "Date : ${booking.date}") ,
                                    booking.status == "pending" ? Row(
                                      children: [
                                        SmallText(text: "status"),
                                        const SizedBox(width:10.0),
                                        Text("Pending",style:GoogleFonts.nunitoSans(color:Colors.red,fontWeight:FontWeight.bold))
                                      ],
                                    ) : Row(
                                      children: [
                                               SmallText(text: "status"),
                                        const SizedBox(width:10.0),
                                        Text(booking.status,style:GoogleFonts.nunitoSans(color:Colors.green,fontWeight:FontWeight.bold))
                                      ],
                                    )
                                  ],
                                ),
                                //trailing: booking["created"] == null ? MediumText(text: DateTime.now().toString()) : MediumText(text: DateTime.fromMillisecondsSinceEpoch(booking["created"] * 1000).toString()),
                              ),
                            ),
                          );
                  }else{
                    return Container();
                  }
                }
              ),
            );
            }

          }else{
            return const SizedBox();
          }
        },
      ),

      bottomSheet:displayDropdown == false ? const SizedBox() : Container(
        height:MediaQuery.of(context).size.height * 0.1,
        padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.05,vertical: 10.0),
        decoration:const BoxDecoration(
         color:Color(0xFFFFFFFF)
        ),

        child:filterValue == "Filter Bookings" ? Container(
          padding:const EdgeInsets.only(left:10.0,right:10.0),
       decoration:BoxDecoration(
        borderRadius:BorderRadius.circular(20.0),
        border:Border.all(
          color:Colors.grey,width:1.0
        ),
        color:Colors.black12
       ),
          width:double.maxFinite,
          child: DropdownButtonHideUnderline(
            child: DropdownButton(
              value:filterValue,
             // disabledHint: Text("Filter Bookings",style:TextStyle(fontFamily: Constants().font,fontSize:14.0,fontWeight:FontWeight.bold,color:Colors.black)),
              items: [
               DropdownMenuItem(value:"Filter Bookings",child: Text("Filter Bookings By",style:TextStyle(fontFamily: Constants().font,color:Colors.black,fontWeight:FontWeight.w400,fontSize:14.0))),
              DropdownMenuItem(value:"Date",child: Text("Date",style:TextStyle(fontFamily: Constants().font,color:Colors.black,fontWeight:FontWeight.w400,fontSize:14.0))),
              DropdownMenuItem(value:"Status",child: Text("Status",style:TextStyle(fontFamily: Constants().font,color:Colors.black,fontWeight:FontWeight.w400,fontSize:14.0))),

            ], onChanged: (value){
              setState((){
                filterValue = value;
              }); 
             
               }),
          ),
        ) : Container(
          child:filterValue == "Date" ? Row(
            children: [
              Container(
                padding:const EdgeInsets.symmetric(horizontal:10.0,vertical: 5.0),
                decoration:BoxDecoration(
                  borderRadius:BorderRadius.circular(16.0),
                  border:Border.all(color:Colors.grey,width:1.0),
                   color:Colors.black12
                ),
                width:MediaQuery.of(context).size.width * 0.7,
                child:TextFormField(
                  onChanged: (value){
                    displayBookingsByDate();
                  },
                  style:TextStyle(color:Colors.black,fontSize:14.0,fontWeight:FontWeight.bold,fontFamily: Constants().font),
                   controller :dateController,
                   decoration:InputDecoration(
                    border:InputBorder.none,
                    hintText: "e.g 2024-12-18",
                    hintStyle: TextStyle(color:Colors.black,fontSize:14.0,fontWeight:FontWeight.bold,fontFamily: Constants().font)
                   )
                )
              ),

              const SizedBox(width:10.0),

              Container(
                //padding:const EdgeInsets.all(1.0),
                decoration:BoxDecoration(
                  shape:BoxShape.circle,
                  color:Constants().primaryBackground
                ),
                child: IconButton(
                  onPressed:(){
                    setState((){
                      filterValue = "Filter Bookings";
                    });
                  },
                  icon:const Icon(Icons.cancel,color:Color(0xFFFFFFFF))
                ),
              )
            ],
          ) : Row(
            children: [
              Container(
                width:MediaQuery.of(context).size.width * 0.7,
          padding:const EdgeInsets.only(left:10.0,right:10.0),
       decoration:BoxDecoration(
        borderRadius:BorderRadius.circular(20.0),
        border:Border.all(
          color:Colors.grey,width:1.0
        ),
        color:Colors.black12
       ),
         
          child: DropdownButtonHideUnderline(
            child: DropdownButton(
              value:statusValue,
             // disabledHint: Text("Filter Bookings",style:TextStyle(fontFamily: Constants().font,fontSize:14.0,fontWeight:FontWeight.bold,color:Colors.black)),
              items: [
               DropdownMenuItem(value:"Select Status",child: Text("Select Status",style:TextStyle(fontFamily: Constants().font,color:Colors.black,fontWeight:FontWeight.w400,fontSize:14.0))),
              DropdownMenuItem(value:"completed",child: Text("Completed",style:TextStyle(fontFamily: Constants().font,color:Colors.black,fontWeight:FontWeight.w400,fontSize:14.0))),
              DropdownMenuItem(value:"active",child: Text("Active",style:TextStyle(fontFamily: Constants().font,color:Colors.black,fontWeight:FontWeight.w400,fontSize:14.0))),
              DropdownMenuItem(value:"pending",child: Text("Pending",style:TextStyle(fontFamily: Constants().font,color:Colors.black,fontWeight:FontWeight.w400,fontSize:14.0))),

            ], onChanged: (value){
              setState((){
                statusValue = value;
              }); 
              displayBookingsByStatus();
               }),
          ),
        ),

        const SizedBox(width:10.0),

          Container(
                //padding:const EdgeInsets.all(1.0),
                decoration:BoxDecoration(
                  shape:BoxShape.circle,
                  color:Constants().primaryBackground
                ),
                child: IconButton(
                  onPressed:(){
                    setState((){
                      filterValue = "Filter Bookings";
                    });
                  },
                  icon:const Icon(Icons.cancel,color:Color(0xFFFFFFFF))
                ),
              )
            ],
          )
        )
      )
    );
  }
}