import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/booking_appointment.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/presentation/user/booking/states/booking_appointment_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookingAppointmentBloc extends Cubit<BookingAppointmentStates>{
  final BookingRepo bookingRepo;
  final AppUserRepo appUserRepo;
  BookingAppointmentBloc({required this.appUserRepo,required this.bookingRepo}) : super(BookingAppointmentsInitial());

  List<BookingAppointment> bookingAppointments = [];
  List<AppUser> staffs = [];

  void getAppointments(bookingId) async{
    try{
      emit(GettingAppointments());
      List<BookingAppointment> appointments = await bookingRepo.getBookingAppointments(bookingId);
      if(appointments.isNotEmpty){
        staffs.clear();
        for(BookingAppointment appointment in appointments){
          AppUser? staff = await appUserRepo.getUserById(appointment.staffId);
          staffs.add(staff!);
        }
        bookingAppointments = appointments;
      }

      emit(GetAppointmentsSuccess(bookingAppointments));
    }catch(e){
      emit(GetAppointmentsError(e.toString()));
    }
  }
}