import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/data/models/booking_appointment.dart';
import 'package:degesh/presentation/user/booking/blocs/booking_appointment_bloc.dart';
import 'package:degesh/presentation/user/booking/compoenents/appointment_card.dart';
import 'package:degesh/presentation/user/booking/states/booking_appointment_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserBookingAppointments extends StatefulWidget {
  final String? bookingId;
  const UserBookingAppointments({super.key,required this.bookingId});

  @override
  State<UserBookingAppointments> createState() => _UserBookingAppointmentsState(bookingId);
}

class _UserBookingAppointmentsState extends State<UserBookingAppointments> {
  String? bookingId;
  _UserBookingAppointmentsState(this.bookingId);



  @override
  void initState() {
    super.initState();
    context.read<BookingAppointmentBloc>().getAppointments(bookingId);
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      
        title: const MediumText(text: "Booking Appointments"),
        centerTitle:true

      ),

      body:BlocBuilder<BookingAppointmentBloc,BookingAppointmentStates>(
        builder:(context,state){
          if(state is GettingAppointments){
            return ThemeHelper().pageLoader();
          }else if(state is GetAppointmentsError){
            return ErrorPage(message: state.message);
          }else if(state is GetAppointmentsSuccess){
            if(state.appointments.isEmpty){
              return ErrorPage(message: "No appointment record");
            }else{
                return  ListView.builder(
              itemCount: state.appointments.length,
              itemBuilder: (context,index){
                final BookingAppointment appointment = state.appointments[index];
                return AppointmentCard(appointment: appointment, staff: context.read<BookingAppointmentBloc>().staffs[state.appointments.indexOf(appointment)]);
              });
            }
          }else{
            return const SizedBox();
          }
        }
      )
    );
  }
}