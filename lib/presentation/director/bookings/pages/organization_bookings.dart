
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/user_circular_image.dart';
import 'package:degesh/common/widgets/user_mediumname.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/presentation/director/bookings/blocs/director_booking_bloc.dart';
import 'package:degesh/presentation/director/bookings/pages/organization_booked_details.dart';
import 'package:degesh/presentation/director/bookings/states/director_booking_states.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/director/dashboard/components/director_menu.dart';
import 'package:degesh/presentation/general/staff_booking/pages/staff_booking_home.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class OrganizationBookings extends StatefulWidget {
  const OrganizationBookings({super.key});

  @override
  State<OrganizationBookings> createState() => _OrganizationBookingsState();
}

class _OrganizationBookingsState extends State<OrganizationBookings> {
  var provider;
 CollectionReference bookings = FirebaseFirestore.instance.collection("bookings");
 dynamic filterValue = "Filter Bookings";
 List organizationBookings = [];
 List searchedBookings = [];
 bool displayDropdown = false;
 final TextEditingController dateController = TextEditingController();
 bool displayMainBookings = true;
 dynamic statusValue = "Select Status";









   

  @override
  initState(){
    super.initState();
    context.read<DirectorBookingBloc>().getBookings(context.read<DirectorDashboardBloc>().organizationData.id);
  }



 _OrganizationBookingsState();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:MediumText(text: "${context.read<DirectorDashboardBloc>().organizationData.name} Bookings"),
        centerTitle: true,
      ),

      drawer:const DirectorMenu(hiddenRoute: "bookings"),

      body:BlocBuilder<DirectorBookingBloc,DirectorBookingStates>(
        builder:(context,state){
          if(state is GettingBookings){
            return ThemeHelper().pageLoader();
          }else if(state is GetBookingError){
            return ErrorPage(message: state.message);
          }else if(state is GetBookingSuccess){
            if(state.bookings.isEmpty){
              return ErrorPage(message: "No Booking Record");
            }else{
                return ListView(
        children: [
           Container(
            decoration: ThemeHelper().containerDecoration(),
            padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
            margin: EdgeInsets.only(top:10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MediumText(text: "Add Booking"),
                GestureDetector(
                  onTap:(){
                    Navigator.push(context,MaterialPageRoute(builder:(context) => StaffBookingHome()));
                  },
                  child: Container(
                    padding: ThemeHelper().widgetPadding(horizontal: 5, vertical: 3),
                    decoration: BoxDecoration(
                      color:const Color(0xFFFFFFFF),
                      borderRadius:BorderRadius.circular(4),
                      boxShadow:[
                        BoxShadow(color:Colors.grey,offset: Offset(0,2),blurRadius: 2),
                        BoxShadow(color:Colors.grey,offset: Offset(2,0),blurRadius: 2)
                      ]
                    ),
                    child: Row(
                      children: [
                        MediumText(text: "Book"),
                        Image(image:AssetImage(AppImages.bookingIcon),width:20)
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
         Column(
            children: state.bookings.map((booking){
              return GestureDetector(
                            onTap:(){
                              Navigator.push(context,MaterialPageRoute(builder:(context) => OrganizationBookedDetails(booking: booking)));
                            },
                            child: Container(
                              margin: const EdgeInsets.only(top:5,bottom: 5.0),
                              decoration:ThemeHelper().containerDecoration(),
                              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                              child: ListTile(
                                leading: SizedBox(
                                  width:MediaQuery.of(context).size.width * 0.15,
                                  child:booking.staffId == "" ?  CircleAvatar(child: Icon(Icons.person)) : UserCircularImage(id: booking.staffId),
                                ),
                                title:booking.staffId == "" ? MediumText(text: "No staff assigned") : UserMediumName(id: booking.staffId),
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
                                       const MediumText(text: "Booked By :"),
                                        UserMediumName(id: booking.userId)
                                      ],
                                     ) ,
                                      MediumText(text: "Date : ${booking.date}") ,
                                    booking.status == "pending" ? Row(
                                      children: [
                                        const SmallText(text: "status"),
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
            }).toList(),
          ),
        ],
      );
            }

          }else if(state is SearchBooking){
            if(state.bookings.isEmpty){
              return ErrorPage(message: "Result not found");
            }else{
        return ListView(
        children: [
           Container(
            decoration: ThemeHelper().containerDecoration(),
            padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
            margin: EdgeInsets.only(top:10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MediumText(text: "Add Booking"),
                GestureDetector(
                  onTap:(){
                    Navigator.push(context,MaterialPageRoute(builder:(context) => StaffBookingHome()));
                  },
                  child: Container(
                    padding: ThemeHelper().widgetPadding(horizontal: 5, vertical: 3),
                    decoration: BoxDecoration(
                      color:const Color(0xFFFFFFFF),
                      borderRadius:BorderRadius.circular(4),
                      boxShadow:[
                        BoxShadow(color:Colors.grey,offset: Offset(0,2),blurRadius: 2),
                        BoxShadow(color:Colors.grey,offset: Offset(2,0),blurRadius: 2)
                      ]
                    ),
                    child: Row(
                      children: [
                        MediumText(text: "Book"),
                        Icon(Icons.book_online_outlined,size: 18)
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
         Column(
            children: state.bookings.map((booking){
              return GestureDetector(
                            onTap:(){
                              Navigator.push(context,MaterialPageRoute(builder:(context) => OrganizationBookedDetails(booking: booking)));
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 10.0),
                              decoration:ThemeHelper().containerDecoration(),
                              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                              child: ListTile(
                                leading: SizedBox(
                                  width:MediaQuery.of(context).size.width * 0.15,
                                  child:booking.staffId == "" ?  CircleAvatar(child: Icon(Icons.person)) : UserCircularImage(id: booking.staffId),
                                ),
                                title:booking.staffId == "" ? MediumText(text: "No staff assigned") : UserMediumName(id: booking.staffId),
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
                                       const MediumText(text: "Booked By :"),
                                        UserMediumName(id: booking.userId)
                                      ],
                                     ) ,
                                      MediumText(text: "Date : ${booking.date}") ,
                                    booking.status == "pending" ? Row(
                                      children: [
                                        const SmallText(text: "status"),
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
            }).toList(),
          ),
        ],
      );
            }
          }else{
            return const SizedBox();
          }
        }
      ),

      bottomSheet:BlocBuilder<DirectorBookingBloc,DirectorBookingStates>(
      builder: (context,state){
        if(state is GetBookingSuccess || state is SearchBooking){
          return Container(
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
             // disabledHint: Text("Filter Bookings",style:GoogleFonts.nunitoSans(fontSize:14.0,fontWeight:FontWeight.bold,color:Colors.black)),
              items: [
               DropdownMenuItem(value:"Filter Bookings",child: Text("Filter Bookings By",style:GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:14.0))),
              DropdownMenuItem(value:"Date",child: Text("Date",style:GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:14.0))),
              DropdownMenuItem(value:"Status",child: Text("Status",style:GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:14.0))),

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
               
                width:MediaQuery.of(context).size.width * 0.7,
                child:TextFormField(
                  onChanged: (value){
                    context.read<DirectorBookingBloc>().displayBookingsByDate(value);
                  },
                  style:GoogleFonts.nunitoSans(color:Colors.black,fontSize:14.0,fontWeight:FontWeight.bold),
                   controller :dateController,
                   decoration:InputDecoration(
                    border:InputBorder.none,
                    hintText: "e.g 2024-12-18",
                    hintStyle: GoogleFonts.nunitoSans(color:Colors.black,fontSize:14.0,fontWeight:FontWeight.bold)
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
        color:Colors.transparent
       ),
         
          child: DropdownButtonHideUnderline(
            child: DropdownButton(
              value:statusValue,
             // disabledHint: Text("Filter Bookings",style:GoogleFonts.nunitoSans(fontSize:14.0,fontWeight:FontWeight.bold,color:Colors.black)),
              items: [
               DropdownMenuItem(value:"Select Status",child: Text("Select Status",style:GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:14.0))),
              DropdownMenuItem(value:"completed",child: Text("Completed",style:GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:14.0))),
              DropdownMenuItem(value:"active",child: Text("Active",style:GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:14.0))),
              DropdownMenuItem(value:"pending",child: Text("Pending",style:GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:14.0))),

            ], onChanged: (value){
              setState((){
                statusValue = value;
              }); 
               context.read<DirectorBookingBloc>().displayBookingsByStatus(statusValue);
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
      );
        }else{
          return const SizedBox();
        }
      },
      )
    );
  }
}