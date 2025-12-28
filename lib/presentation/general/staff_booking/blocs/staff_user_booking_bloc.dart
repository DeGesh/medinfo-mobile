import 'package:degesh/data/models/booking.dart';
import 'package:degesh/data/models/director_notification.dart';
import 'package:degesh/data/models/patients.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/presentation/general/staff_booking/states/staff_user_booking_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StaffUserBookingBloc extends Cubit<StaffUserBookingStates>{
  final BookingRepo bookingRepo;
  final AppUserRepo appUserRepo;
  StaffUserBookingBloc({required this.appUserRepo,required this.bookingRepo}) : super(StaffUserBookingInitial());


  void verifyPhoneNumber(String phoneNumber) async{
    try{
      emit(VerifyingPhoneNumber());
      Map<String,dynamic> responseData = await appUserRepo.verifyPhoneNumber(phoneNumber);
      if(responseData["status"] == true){
        emit(VerifyPhoneNumberSuccess(responseData["user"]));
      }else{
        emit(VerifyPhoneNumberError(responseData["message"]));
      }
    }catch(e){
      emit(VerifyPhoneNumberError(e.toString()));
    }
  }



   void saveBooking(Booking booking,Patients patients,DirectorNotification notification) async{
    try{
      emit(SavingBooking());
      Booking responseData = await bookingRepo.completeStaffBooking(booking, patients,notification);
      emit(SaveBookingSuccess(responseData));
    }catch(e){
      emit(SaveBookingError(e.toString()));
    }
   }





}