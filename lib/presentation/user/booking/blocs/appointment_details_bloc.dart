import 'package:degesh/data/models/booking_appointment.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/presentation/user/booking/states/appointment_details_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppointmentDetailsBloc extends Cubit<AppointmentDetailsStates>{
  final BookingRepo bookingRepo;
  AppointmentDetailsBloc({required this.bookingRepo}) : super(AppointmentDetailsInitial());


   validateAppointment(BookingAppointment appointment){
    if(appointment.status == "pending"){
      emit(PendingAppointment(appointment));
    }else if(appointment.status == "active"){
      emit(ActiveAppointment(appointment));
    }else if(appointment.status == "completed"){
      emit(CompletedAppointment(appointment));
    }
  }
}