import 'package:degesh/data/models/booking.dart';
import 'package:degesh/data/models/director_notification.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/data/models/patients.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/presentation/user/booking/states/user_booking_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserBookingBloc extends Cubit<UserBookingStates>{
  final BookingRepo bookingRepo;
  UserBookingBloc({required this.bookingRepo}) : super(UserBookingInitial());
  List<Booking> bookings = [];

  
  void getUserBookings(String uid) async{
    try{
      emit(GettingUserBookings());
      List<Booking> userBookings = await bookingRepo.getUserBookings(uid);
      bookings = userBookings;
      emit(GetUserBookingSuccess(bookings));
    }catch(e){
      emit(GetUserBookingError(e.toString()));
    }
  }


  void getProviders(String country) async{
    try{
      emit(GettingProviders());
      List<Organization> providers = await bookingRepo.getProvidersByCountry(country, 300);
      if(providers.isEmpty){
       List<Organization> allProviders = await bookingRepo.getAllProviders(400);
       emit(GetProvidersSuccess(allProviders));
      }else{
        emit(GetProvidersSuccess(providers));
      }
    }catch(e){
      emit(GetProvidersError(e.toString()));
    }
  }



   void saveBooking(Booking booking,Patients patients,DirectorNotification notification) async{
    try{
      emit(SavingBooking());
      String responseData = await bookingRepo.completeBooking(booking, patients,notification);
      emit(SaveBookingSuccess(responseData));
    }catch(e){
      emit(SaveBookingError(e.toString()));
    }
   }




}