import 'dart:typed_data';

import 'package:degesh/data/models/booking_appointment.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/presentation/user/booking/states/appointment_methods_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppointmentMethodsBloc extends Cubit<AppointmentMethodsStates>{
  final BookingRepo bookingRepo;
  AppointmentMethodsBloc({required this.bookingRepo}) : super(AppointmentMetodsInitial());



  void activateAppointment(BookingAppointment appointment) async{
    try{
      emit(ActivatingAppointment());
      final BookingAppointment responseData = await bookingRepo.activateAppointment(appointment);
      emit(ActivateAppointmentSuccess(responseData));
    }catch(e){
      emit(ActivateAppointmentError(e.toString()));
    }
  }


   void saveRecommendation(String recommendation,String appointmentId) async{
      try{
        emit(SavingRecommendation());
        BookingAppointment appointment = await bookingRepo.saveRecommendation(recommendation, appointmentId);
        emit(SaveRecommendationSuccess(appointment));
      }catch(e){
        emit(SaveRecommendationError(e.toString()));
      }
   }

   void savePrescription(String prescription,String appointmentId) async{
    try{
      emit(SavingPrescrition());
      BookingAppointment appointment = await bookingRepo.savePrescription(prescription, appointmentId);
      emit(SavePrescriptionSuccess(appointment));
    }catch(e){
      emit(SavePrescriptionError(e.toString()));
    }
   }



   void saveSignature(Uint8List signature,String appointmentId) async{
    try{
      emit(SavingSignature());
      Map<String,dynamic> responseData = await bookingRepo.saveSignature(signature, appointmentId);
      if(responseData["status"] == true){
        emit(SaveSignatureSuccess(responseData["appointment"]));

      }else{
        emit(SaveSignatureError("user attendance could not be saved,please try again later"));
      }
    }catch(e){
      emit(SaveSignatureError(e.toString()));
    }
   }




}