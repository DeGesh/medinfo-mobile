
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/user_mediumname.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/booking.dart';
import 'package:degesh/data/models/director_notification.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/data/models/patients.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/director/bookings/pages/booking_appointment_setup.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/general/staff_booking/blocs/staff_user_booking_bloc.dart';
import 'package:degesh/presentation/general/staff_booking/states/staff_user_booking_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class StaffProcessBooking extends StatefulWidget {
  final AppUser user;
  const StaffProcessBooking({super.key,required this.user});

  @override
  State<StaffProcessBooking> createState() => _StaffProcessBookingState(user);
}

class _StaffProcessBookingState extends State<StaffProcessBooking> {
  AppUser? user;
  _StaffProcessBookingState(this.user);
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController symptomsController = TextEditingController();
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();
   Organization? organization;



  
  completeBooking() async{
  if(!formkey.currentState!.validate()){
    return;
  }else{
    formkey.currentState!.save();
    
      Patients patient = Patients(
        id: DateTime.now().millisecondsSinceEpoch.toString(), 
        city: user!.city, 
        country: user!.country, 
        name: user!.title + " " + user!.name, 
        organizationId: organization!.id, 
        userId: user!.uid);

    
         String bookingId = DateTime.now().millisecondsSinceEpoch.toString();
         Booking booking = Booking(
          id: bookingId, 
          amount: 0.0, 
          created:  DateTime.now().millisecondsSinceEpoch, 
          date: DateFormat("yMEd").format(DateTime.now()), 
          description: descriptionController.text, 
          organizationId: organization!.id, 
          scheduleId: "", 
          specialization: "", 
          staffId: "", 
          status: "pending", 
          symptoms: symptomsController.text, 
          userId: user!.uid);

          DirectorNotification notification = DirectorNotification(
            id: DateTime.now().millisecondsSinceEpoch.toString(), 
          content: user!.name + " has set up a booking for your organization,please check", 
          date: DateTime.now().millisecondsSinceEpoch, 
          directorId: organization!.directorId, 
          identificationId: bookingId, 
          name: user!.name, 
          notificationType: "user booking", 
          organizationId: organization!.id, 
          status: "pending");

          final staffUserBookingBloc = context.read<StaffUserBookingBloc>();
          staffUserBookingBloc.saveBooking(booking, patient,notification);
  }
 }
  

  @override
  initState(){
   if(context.read<AuthBloc>().appUser.usertype == "Organization"){
     setState(() {
       organization = context.read<DirectorDashboardBloc>().organizationData;
     });
   }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        centerTitle: true,
        title: Row(
          children: [
            UserMediumName(id: user!.uid),
            MediumText(text: " Booking")
          ],
        ),
      ),

      body:ListView(
        children: [
          ThemeHelper().gap(context, 0.005),
          Container(
            decoration: ThemeHelper().containerDecoration(),
            padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
            child: Form(
              key: formkey,
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: SmallText(text: "Fill the details below to process booking"))
                    ],
                  ),


                    ThemeHelper().gap(context, 0.01),
          
              Container(
                decoration: ThemeHelper().containerDecoration(),
                child: Column(
                  children: [
                    const Row(
                      children: [
                        MediumText(text: "Brief Description"),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(child: SmallText(text: "A brief description of why you are booking, which is needed"))
                      ],
                    ),
          
                    const SizedBox(height: 5.0),
          
                     TextFormField(
                       keyboardType: TextInputType.text,
                       controller: descriptionController,
                        maxLines: 20,
                        minLines: 2,
                       style:inputStyle(),
                       decoration:InputDecoration(
                         hintText:"fill here...",
                       ),
                       validator:(value){
                        if(value!.isEmpty){
                          return "please enter a brief description of why you are booking";
                        }
                        return null;
                       }
                     ),
                  ],
                ),
              ),
          
              ThemeHelper().gap(context, 0.03),
          
              Container(
                decoration: ThemeHelper().containerDecoration(),
                child: Column(
                  children: [
                   const Row(
                    children: [
                      MediumText(text: "Symptoms(if any)"),
                    ],
                   ),
                  const Row(
                    children: [
                      Expanded(
                        child: SmallText(text: "List the various symptoms you or the patient is experiencing, which is important for the booking"),
                      )
                    ],
                   ),
                    const SizedBox(height: 5.0),
                    TextFormField(
                      style:inputStyle(),
                      keyboardType: TextInputType.text,
                      controller: symptomsController,
                       maxLines: 10,
                       minLines: 1  ,
                      decoration:InputDecoration(
                        hintText:"List Here",
                      ),
                      validator:(value){
                        if(value!.isEmpty){
                          return "please add the symptoms your experience";
                        }
                        return null;
                      }
                    ),
                  ],
                ),
              ),
            ThemeHelper().gap(context, 0.02),

            SizedBox(
              width:double.maxFinite,
              child: BlocConsumer<StaffUserBookingBloc,StaffUserBookingStates>(
                builder: (context,state){
                  if(state is SavingBooking){
                 return BigButton(context, text: "Complete Booking", pressed:(){
              }, isLoading: true);
                  }else{
                    return BigButton(context, text: "Complete Booking", pressed:(){
                completeBooking();
              }, isLoading: false);
                  }
                }, listener: (context,state){
                  if(state is SaveBookingError){
                    ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                  }else if(state is SaveBookingSuccess){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => BookingAppointmentSetup(booking: state.booking,userDetails: user!)));
                  }
                }),
            ),

           ThemeHelper().gap(context, 0.02)
              
                
              
                ],
              ),
            ),
          )
        ],
      )
    );
  }
}