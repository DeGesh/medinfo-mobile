import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/booking.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/presentation/director/bookings/blocs/booking_schedule_bloc.dart';
import 'package:degesh/presentation/director/bookings/pages/complete_booking_setup.dart';
import 'package:degesh/presentation/director/bookings/states/booking_schedule_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookingSchedule extends StatefulWidget {
  final Booking booking;
  final AppUser staffUserDetails;
  final Staff staff;
  const BookingSchedule({super.key,required this.staff,required this.booking,required this.staffUserDetails});

  @override
  State<BookingSchedule> createState() => _BookingScheduleState(staff,booking,staffUserDetails);
}

class _BookingScheduleState extends State<BookingSchedule> {
 Booking? booking;
 AppUser? staffUserDetails;
 Staff? staff;
 _BookingScheduleState(this.staff,this.booking,this.staffUserDetails);

 @override
  void initState() {
    super.initState();
    context.read<BookingScheduleBloc>().getSchedules(staff!.id);
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: MediumText(text: "Booking schedule"),
      ),

      body:SafeArea(
        child: ListView(
          children: [
            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: MediaQuery.of(context).size.width * 0.03, vertical:10.0),
              child: Column(
                children: [
                   Row(
                    children: [
                      Expanded(child: SmallText(text: "select the scheduled day for the booking appointment with this client"))
                    ],
                   ),
            
                     ThemeHelper().gap(context, 0.01),
            
                     Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MediumText(text: "Selected Staff Details")
                      ],
                     ),
            
                      ThemeHelper().gap(context, 0.01),
            
                     Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                         CachedNetworkImage(
                          imageUrl: staffUserDetails!.image,
                          imageBuilder: (context,staffImage){
                            return CircleAvatar(radius:50,backgroundImage: staffImage);
                          },
                         )
                      ],
                     ),
            
                     Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MediumText(text: "${staffUserDetails!.title} ${staffUserDetails!.name}")
                      ],
                     ),
            
                     
                     Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MediumText(text: "Specialization : ${staff!.specialization}")
                      ],
                     ),
            
            
                        Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MediumText(text: "Address : ${staffUserDetails!.address}"),
                      ],
                     ),
            
            
                      
                     Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MediumText(text: "City : ${staffUserDetails!.city}"),
                      ],
                     ),
            
                      
                     Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MediumText(text: "State/Province : ${staffUserDetails!.state}")
                      ],
                     ),
            
                      
                     Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MediumText(text: "Country : ${staffUserDetails!.country}")
                      ],
                     )
                ],
              ),
            ),

            ThemeHelper().gap(context, 0.01),

            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: MediaQuery.of(context).size.width * 0.03, vertical: 20.0),
              child: BlocBuilder<BookingScheduleBloc,BookingScheduleStates>(
                builder: (context,state){
                  if(state is GetSchedulesError){
                    return ErrorPage(message: state.message);
                  }else if(state is GetSchedulesSuccess){
                    if(state.staffSchedules.isEmpty){
                      return ErrorPage(message: "Staff has no schedule record");
                    }else{
                        return Column(
                children: [
                  Row(
                    children: [
                      MediumText(text: "Select Schedule")
                    ],
                  ),



                        Container(
                width:double.maxFinite,
                     margin:const EdgeInsets.only(bottom:15.0,top:5.0),
                     padding:const EdgeInsets.only(left:10.0,right:10.0),
                      decoration:BoxDecoration(
                       borderRadius:BorderRadius.circular(20.0),
                       border:Border.all(
                         color:Colors.grey,width:1.0
                       ),
                      
                      ),
                     child: DropdownButtonHideUnderline(
                       child: DropdownButton(
                         value:context.read<BookingScheduleBloc>().selectedSchedule,
                         items: state.staffSchedules.map((schedule){
                           return DropdownMenuItem(value:schedule,child: Row(
                            children: [
                            MediumText(text: "${schedule.day} ${schedule.timeFrom} - ${schedule.timeTo}")
                            ],
                           ));
                         }).toList(), 
                         onChanged: (value){
                            context.read<BookingScheduleBloc>().selectSchedule(value!);
                            setState(() {
                              
                            });
                         }
                         ),
                     )
                   ),

                   ThemeHelper().gap(context, 0.02),

                   SizedBox(width:double.maxFinite,
                   child: BigButton(context, text: "Proceed", pressed:(){
                    Navigator.push(context,MaterialPageRoute(builder: (context) => CompleteBookingSetup(booking:booking!,schedule: context.read<BookingScheduleBloc>().selectedSchedule,staff: staff!,staffFullName: "${staffUserDetails!.title} ${staffUserDetails!.name}",)));
                   }, isLoading:false),
                   )
                ],
              );
                    }
                  }else{
                    return const SizedBox();
                  }
                },
              )
            )


          ],
        )
      )
    );
  }
}