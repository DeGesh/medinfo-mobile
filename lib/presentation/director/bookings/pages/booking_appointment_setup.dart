
import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/booking.dart';
import 'package:degesh/presentation/director/bookings/blocs/booking_setup_bloc.dart';
import 'package:degesh/presentation/director/bookings/pages/booking_schedule.dart';
import 'package:degesh/presentation/director/bookings/states/booking_setup_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class BookingAppointmentSetup extends StatefulWidget {
  final Booking booking;
    final AppUser userDetails;
  const BookingAppointmentSetup({super.key,required this.booking,required this.userDetails});

  @override
  State<BookingAppointmentSetup> createState() => _BookingAppointmentSetupState(booking,userDetails);
}

class _BookingAppointmentSetupState extends State<BookingAppointmentSetup> {
  Booking? booking;
  AppUser? userDetails;
  _BookingAppointmentSetupState(this.booking,this.userDetails);
 






  @override
  void initState() {
    super.initState();
    context.read<BookingSetupBloc>().getStaffs(booking!.organizationId);
  }


  submitHourlyBookingAppointment() async{
    /*
    if(isLoading == true){
      return false;
    }else{
      if(amountController.text == ""){
        ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("Please enter booking amount"));
      }else if(selectedDate == "Select Appointment Date"){
        ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("Select appointment Date"));
      }else if(selectedTime == "Select Appointment Time"){
        ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("Select Appointment Time"));
      }else{

        try{
          setState(() {
            isLoading = true;
          });
          var data = {
            "name" : userDetails!["name"],
            "email" : userDetails!["email"],
            "amount" : int.parse(amountController.text),
            "package_name" : packageDetails!["package_name"]
          };

          //var response = await ApiServices().postData(data, "send_bookingactivation_email");
          var statusCode = 200;//response.statusCode;
          if(statusCode == 200){
            //var body = jsonDecode(response.body);
            var status = true;//body["status"];
            if(status == true){
             var appointmentId = DateTime.now().millisecondsSinceEpoch.toString();
             await FirebaseFirestore.instance.collection("booking_appointments").doc(appointmentId).set({
              "appointment_id" : appointmentId,
              "booking_id" : booking!["booking_id"],
              "date" : selectedDate,
              "time" : selectedTime,
              "status" : "pending",
              "staff_id" : booking!["staff_id"],
              "staff_recommendation" : "",
              "staff_prescription" : "",
              "user_id" : booking!["user_id"],
              "user_attendance" : ""
             });

             await FirebaseFirestore.instance.collection("bookings").doc(booking!["booking_id"]).update({
              "amount" : int.parse(amountController.text)
             });
             var staff = await FirebaseFirestore.instance.collection("users").doc(booking!['staff_id']).get();
             var notificationId = DateTime.now().millisecondsSinceEpoch.toString();
             await FirebaseFirestore.instance.collection("user_notifications").doc(notificationId).set({
              "notification_id" : notificationId,
              "user_id" : booking!["user_id"],
              "notification_type" : "booking_activation",
              "booking_id" : booking!["booking_id"],
              "status" : "pending",
              "message" : "Your booking for ${staff["title"]} ${staff['name']} for ${booking!["specialization"]} has been activated and a payment of ${amountController.text} is required"
             });

             Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => BookingSetupSuccess(booking: booking!, amount: int.parse(amountController.text))), (route) => false);



            }else{
              print("erro");
            }
          }else{
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("Appointment setup could not be processed"));
          }


          setState(() {
            isLoading = false;
          });
        }catch(e){
          print(e.toString());
        }
      }
    }
    */
  }




  


 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: const MediumText(text: "Booking Setup"),
        centerTitle: true,
      ),

      body:SafeArea(
        child: ListView(
          children: [
            Container(
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              decoration: ThemeHelper().containerDecoration(),
              child: const Row(
                children: [
                  Expanded(child: SmallText(text:"Fill in the booking details below to set up an appointment for this booking"))
                ],
              ),
            ),


            BlocBuilder<BookingSetupBloc,BookingSetupStates>(builder: (context,state){
              if(state is GettingBookingSetup){
                return ThemeHelper().pageLoader();
              }else if(state is GetBookingSetupError){
                return ErrorPage(message: state.message);
              }else if(state is GetBookingSetupSuccess){
                return Container(
               padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              decoration: ThemeHelper().containerDecoration(),
              child: Column(
                children: [

                Row(
                  children: [
                    MediumText(text: "Select Staff"),
                    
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
                         value:context.read<BookingSetupBloc>().selectedStaff,
                         items: state.staffs.map((staff){
                           return DropdownMenuItem(value:staff,child: Row(
                            children: [
                             CachedNetworkImage(
                              imageUrl: context.read<BookingSetupBloc>().users[state.staffs.indexOf(staff)].image,
                              imageBuilder: (context,staffImage){
                                return  CircleAvatar(
                                  radius:20,
                                  backgroundImage: staffImage,
                                );
                              },
                             ),

                             const SizedBox(width:10.0),


                             MediumText(text: "${context.read<BookingSetupBloc>().users[state.staffs.indexOf(staff)].title} ${context.read<BookingSetupBloc>().users[state.staffs.indexOf(staff)].name}")
                            ],
                           ));
                         }).toList(), 
                         onChanged: (value){
                            context.read<BookingSetupBloc>().selectStaff(value!,state.staffs.indexOf(value));
                            setState(() {
                              
                            });
                         }
                         ),
                     )
                   ),

                   ThemeHelper().gap(context, 0.02),

                   Row(
                    children: [
                      MediumText(text: "Staff Specialization :")
                    ],
                   ),

                   Row(
                    children: [
                      MediumText(text: "${context.read<BookingSetupBloc>().selectedStaff.specialization}")
                    ],
                   ),


                   ThemeHelper().gap(context, 0.03),


                   SizedBox(width:double.maxFinite,
                   child: BigButton(context, text: "Continue", pressed: (){
                    Navigator.push(context,MaterialPageRoute(builder:(context) => BookingSchedule(staff:context.read<BookingSetupBloc>().selectedStaff,booking: booking!,staffUserDetails:context.read<BookingSetupBloc>().users[context.read<BookingSetupBloc>().selectedStaffUserIndex])));
                   }, isLoading:false),
                   )







                ],
              ),
                );
              }else{
                return const SizedBox();
              }
            })

           

         

          
          ],
        ),
      )
    );
  }
}