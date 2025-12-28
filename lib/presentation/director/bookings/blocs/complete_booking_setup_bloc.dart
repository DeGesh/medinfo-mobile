import 'package:degesh/data/models/booking_appointment.dart';
import 'package:degesh/data/models/user_notification.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/presentation/director/bookings/states/complete_booking_setup_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CompleteBookingSetupBloc extends Cubit<CompleteBookingSetupStates>{
  final BookingRepo bookingRepo;
  CompleteBookingSetupBloc({required this.bookingRepo}) : super(CompleteBookingSetupInitial());

  void completeBookingSetup(Map<String,dynamic> data,UserNotification notification,BookingAppointment appointment) async{
    try{
      emit(SavingBookingSetup());
      String setupResponse = await bookingRepo.completeBookingSetup(data, appointment, notification);
      if(setupResponse == "booking setup successfully"){
        emit(SaveBookingSetupSuccess(setupResponse + ", the booking becomes active once the user makes payment"));
      }else{
        emit(SaveBookingSetupError("booking setup could not be concluded, please try again"));
      }
    }catch(e){
      emit(SaveBookingSetupError(e.toString()));
    }
  }
}