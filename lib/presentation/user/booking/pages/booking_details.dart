
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/booking.dart';
import 'package:degesh/data/models/director_notification.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/data/models/patients.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/user/booking/blocs/user_booking_bloc.dart';
import 'package:degesh/presentation/user/booking/pages/booking_completion.dart';
import 'package:degesh/presentation/user/booking/states/user_booking_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';


class UserBookingDetails extends StatefulWidget {
  final Organization provider;
  const UserBookingDetails({super.key,required this.provider});

  @override
  State<UserBookingDetails> createState() => _UserBookingDetailsState(provider);
}

class _UserBookingDetailsState extends State<UserBookingDetails> {
  Organization? provider;
  _UserBookingDetailsState(this.provider);
  AppUser? user;
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController symptomsController = TextEditingController();
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();


/*
  getSchedule() async{
    var schedules = await FirebaseFirestore.instance.collection("schedules").where("staff_id",isEqualTo: professional!["staff_id"]).get();
    if(schedules.size > 0){
       setState(() {
          for(var i = 0; i < schedules.docs.length;i++){
          scheduleList.add(schedules.docs[i]);
      }
         scheduleId = schedules.docs[0]["schedule_id"];
       });
    }
  }*/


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
        organizationId: provider!.id, 
        userId: user!.uid);

    
         String bookingId = DateTime.now().millisecondsSinceEpoch.toString();
         Booking booking = Booking(
          id: bookingId, 
          amount: 0.0, 
          created:  DateTime.now().millisecondsSinceEpoch, 
          date: DateFormat("yMEd").format(DateTime.now()), 
          description: descriptionController.text, 
          organizationId: provider!.id, 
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
          directorId: provider!.directorId, 
          identificationId: bookingId, 
          name: user!.name, 
          notificationType: "user booking", 
          organizationId: provider!.id, 
          status: "pending");

          final userBookingBloc = context.read<UserBookingBloc>();
          userBookingBloc.saveBooking(booking, patient,notification);
  }
 }


  @override
  void initState() {
    super.initState();
    setState(() {
      user = context.read<AuthBloc>().appUser;
    });
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
   
        title: MediumText(text: "Commplete ${provider!.name} Booking"),
      ),

     body:SafeArea(
      child: SingleChildScrollView(
        child: Form(
          key:formkey,
          child: Column(
            children: [
              ThemeHelper().gap(context, 0.005),
              Container(
                decoration: ThemeHelper().containerDecoration(),
                padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
                child: const Row(
                  children: [
                    Expanded(child: SmallText(text: "please fill up the details below to complete your booking process"))
                  ],
                ),
              ),
          
              ThemeHelper().gap(context, 0.005),
          
              Container(
                decoration: ThemeHelper().containerDecoration(),
                padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 20.0),
                child: Column(
                  children: [
                    const Row(
                      children: [
                        MediumText(text: "Brief Description"),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(child: SmallText(text: "A brief description of why you are booking  ${provider!.name} for, which is needed"))
                      ],
                    ),
          
                    const SizedBox(height: 20.0),
          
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
          
              ThemeHelper().gap(context, 0.005),
          
              Container(
                decoration: ThemeHelper().containerDecoration(),
                padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 20),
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
                    const SizedBox(height: 20.0),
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
            ThemeHelper().gap(context, 0.005),

            Padding(
    padding: const EdgeInsets.all(8.0),
    child: SizedBox(
      width:double.maxFinite,
      child: BlocConsumer<UserBookingBloc,UserBookingStates>(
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
            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => BookingCompletion()), (route) => false);
          }
        }),
    ),
  )




            ]
          
      )
     )
    )
     )
    );

  }
}