import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/booking.dart';
import 'package:degesh/data/models/booking_appointment.dart';
import 'package:degesh/data/models/schedule.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/data/models/user_notification.dart';
import 'package:degesh/presentation/director/bookings/blocs/complete_booking_setup_bloc.dart';
import 'package:degesh/presentation/director/bookings/pages/organization_bookings.dart';
import 'package:degesh/presentation/director/bookings/states/complete_booking_setup_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CompleteBookingSetup extends StatefulWidget {
  final Staff staff;
  final Schedule schedule;
  final Booking booking;
  final String staffFullName;
  
  const CompleteBookingSetup({super.key,required this.booking,required this.schedule,required this.staff,required this.staffFullName});

  @override
  State<CompleteBookingSetup> createState() => _CompleteBookingSetupState(booking,schedule,staff,staffFullName);
}

class _CompleteBookingSetupState extends State<CompleteBookingSetup> {
   Booking? booking;
   Schedule? schedule;
   Staff? staff;
   String? staffFullName;
   _CompleteBookingSetupState(this.booking,this.schedule,this.staff,this.staffFullName);
    final TextEditingController amountController = TextEditingController();
  int? bookingDuration;
  String? selectedDate = "Select Appointment Date";
  int? appointmentDate;
  List weekDays = [
    "Monday","Tuesday","Wednesday","Thursday","Friday","Saturday","Sunday"
  ];
  String? selectedTime = " Select Appointment Time";

    _showDatePicker() {
    showDatePicker(
      context: context, 
      currentDate: DateTime.now(),
      firstDate: DateTime(2020), 
      lastDate: DateTime(4000)
      ).then((value){
         var date = value.toString();
          var dateParse = DateTime.parse(date);
          var realDate = "${dateParse.year}-${dateParse.month}-${dateParse.day}";
          setState(() {
            selectedDate = weekDays[value!.weekday - 1] + " " + realDate;
            appointmentDate = value!.weekday;
          });
          print(appointmentDate);
      });
  }


  _showTimePicker(){
    showTimePicker(
      context: context,
      initialTime: TimeOfDay.now()
      ).then((value){
        setState(() {
          selectedTime = value!.format(context).toString();
        });
      });
  }




       saveBooking() async{
      if(amountController.text == ""){
        ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("Please enter booking amount"));
      }else if(selectedDate == "Select Appointment Date"){
        ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("Select appointment Date"));
      }else if(selectedTime == "Select Appointment Time"){
        ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("Select Appointment Time"));
      }else{
        var data = {
          "staff_id" : staff!.id,
          "amount"  : double.parse(amountController.text),
          "schedule_id" : schedule!.id,
          "booking_id" : booking!.id
        };

      
        BookingAppointment appointment = BookingAppointment(
          id:DateTime.now().millisecondsSinceEpoch.toString(), bookingId: booking!.id, 
          date: selectedDate!, staffPrescription:"", 
          staffId: staff!.id, 
          staffRecommendation: "", 
          status: "pending", 
          time: selectedTime!, 
          userAttendance: "", 
          userId: booking!.userId);

        UserNotification notification = UserNotification(id: DateTime.now().millisecondsSinceEpoch.toString(), 
        bookingId: booking!.id, 
        message: "Your booking has been activated and a payment of ${amountController.text} is required", 
        notificationType: "booking_activation", 
        status: "pending", 
        userId: booking!.userId);


        final completeSetupBloc = context.read<CompleteBookingSetupBloc>();
        completeSetupBloc.completeBookingSetup(data, notification, appointment);



      }
  }






  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: const MediumText(text: "Completee Booking Setup"),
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
                  Expanded(child: SmallText(text:"Fill in the amount and appointment details below to set up an appointment for this booking"))
                ],
              ),
            ),

            ThemeHelper().gap(context, 0.01),

           

           
          
            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   const MediumText(text: "Booking Amount"),
                   const SizedBox(height:5.0),
                  TextFormField(controller: amountController,keyboardType: TextInputType.number,
                  style:inputStyle(),
                  decoration:InputDecoration(hintText: "Enter Booking amount",)
                  ),

                    ThemeHelper().gap(context, 0.03),
                   const MediumText(text: "Select Appointment date"),
                    Row(children: [ Expanded(
          child: SmallText(text:"Note: Appointment day must be ${schedule!.day}"),
        )
      ],
     ),

      TextFormField(
         readOnly: true,
         onTap:(){
      _showDatePicker();
         },
        style:inputStyle(),
        decoration:InputDecoration(
          hintText:"$selectedDate",
        )
      ),

    ThemeHelper().gap(context,0.03),
     const MediumText(text: "Select Appointment Time"),
     Row(
      children: [
        Expanded(
          child: SmallText(text:"Note: Appointment Time must fall between ${schedule!.timeFrom} - ${schedule!.timeTo}"),
        )
      ],
     ),

      TextFormField(
         readOnly: true,
         onTap:(){
      _showTimePicker();
         },
        style:inputStyle(),
        decoration:InputDecoration(
          hintText:"$selectedTime",
        )
      ),

    ThemeHelper().gap(context, 0.03),

     SizedBox(
      width:double.maxFinite,
       child: BlocConsumer<CompleteBookingSetupBloc,CompleteBookingSetupStates>(
        builder:(context,state){
          if(state is SavingBookingSetup){
            return BigButton(context, text: "Save", pressed: (){
           }, isLoading: true);
          }else{
            return BigButton(context, text: "Save", pressed: (){
            saveBooking();
           }, isLoading: false);
          }
        },
        listener: (context,state){
          if(state is SaveBookingSetupError){
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
          }else if(state is SaveBookingSetupSuccess){
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.successMessage));
            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => OrganizationBookings()), (Route) => false);
          }
        },
       ),
     ),


   ThemeHelper().gap(context, 0.02)


                ],
              ),
            ),


          
          ],
        ),
      )
    );
  }
}