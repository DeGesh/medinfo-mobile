
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/booking_card.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/user_circular_image.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/user/booking/blocs/user_booking_bloc.dart';
import 'package:degesh/presentation/user/booking/pages/start_booking.dart';
import 'package:degesh/presentation/user/booking/states/user_booking_states.dart';
import 'package:degesh/presentation/user/dashboard/components/user_menu.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class UserBookings extends StatefulWidget {
  const UserBookings({super.key});

  @override
  State<UserBookings> createState() => _UserBookingsState();
}

class _UserBookingsState extends State<UserBookings> {
AppUser? user;
final TextEditingController searchController = TextEditingController();
@override
  void initState() {
    super.initState();
    setState(() {
      user = context.read<AuthBloc>().appUser;
    });
    final userBookingBloc = context.read<UserBookingBloc>();
    userBookingBloc.getUserBookings(user!.uid);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:const MediumText(text: "My Bookings"),
        centerTitle: true,
      ),
      drawer: const UserMenu(hiddenRoute: "bookings"),

      body:Column(
        children: [
          ThemeHelper().gap(context, 0.005),
          Container(
            padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
            decoration: ThemeHelper().containerDecoration2(),
            child:Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const MediumText(text: "Booking history"),
                    GestureDetector(
                      onTap: (){
                       Navigator.push(context,MaterialPageRoute(builder:(context) => const StartBooking()));
                      },
                      child: Container(
                        padding:const EdgeInsets.all(5.0),
                        decoration:BoxDecoration(
                          shape:BoxShape.circle,
                          color:Constants().primaryBackground.withOpacity(0.3)
                        ),
                        child: Image(image:AssetImage(AppImages.bookingIcon),width:30.0),
                      ),
                    )
                  ],
                ),
                ThemeHelper().gap(context,0.02),
                TextFormField(
                  controller: searchController,
                  style:TextStyle(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0,fontFamily: Constants().font),
                  decoration:InputDecoration(
                    hintText:"search by date",
                    border:InputBorder.none,
                    hintStyle: TextStyle(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0,fontFamily: Constants().font)
                  )
                ),
              ],
            ),
          ),ThemeHelper().gap(context, 0.005),

          BlocBuilder<UserBookingBloc,UserBookingStates>(
            builder: (context,state){
              if(state is GettingUserBookings){
                return Column(
                  children: [
                    ThemeHelper().gap(context, 0.2),
                    ThemeHelper().pageLoader()
                  ],
                );
              }else if(state is GetUserBookingError){
                 return ErrorPage(message: state.message);
              }else if(state is GetUserBookingSuccess){
                if(state.bookings.isEmpty){
                   return const Center(
                    child:MediumText(text: "You have no booking record"),
                  );
                }else{
                  return Column(
                    children: state.bookings.map((booking){
                      return BookingCard(booking: booking);
                    }).toList()
                  );
                }

              }else{
                return const SizedBox();
              }
            }),

       

          ThemeHelper().gap(context, 0.1),
        ],
      ),
      
    );
  }
}