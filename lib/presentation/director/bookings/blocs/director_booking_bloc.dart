import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/booking.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/presentation/director/bookings/states/director_booking_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DirectorBookingBloc extends Cubit<DirectorBookingStates>{
  final BookingRepo bookingRepo;

  DirectorBookingBloc({required this.bookingRepo}) : super(DirectorBookingInitial());
  List<Booking> bookings = [];

  
  void getBookings(String organizationId) async{
    try{
      emit(GettingBookings());
      List<Booking> bookingData = await bookingRepo.getProviderBookings(organizationId);
      bookings = bookingData;
      emit(GetBookingSuccess(bookings));
    }catch(e){
      emit(GetBookingError(e.toString()));
    }
  }


  displayBookingsByDate(String date){
    if(date.isEmpty){
      emit(GetBookingSuccess(bookings));
    }else{
      List<Booking> result = bookings.where((booking) => booking.date  == date).toList();
      emit(SearchBooking(result));

    }
  }


  displayBookingsByStatus(String status){
    if(status == "Select Status"){
      emit(GetBookingSuccess(bookings));
    }else{
      List<Booking> result = bookings.where((booking) => booking.status == status).toList();
      emit(SearchBooking(result));
    }
  }



 



}