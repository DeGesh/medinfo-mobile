import 'package:degesh/data/models/booking.dart';
import 'package:degesh/domain/repositories/organization_repo.dart';
import 'package:degesh/presentation/director/staffs/states/director_staff_booking_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DirectorStaffBookingBloc extends Cubit<DirectorStaffBookingStates>{
   final OrganizationRepo organizationRepo;
   DirectorStaffBookingBloc({required this.organizationRepo}) : super(DirectorStaffBookingInitial());

   List<Booking> staffBookings = [];

   void getStaffBookings(String staffId) async{
    try{
      emit(GettingStaffBooking());
      List<Booking> staffBookingsData = await organizationRepo.staffBookings(staffId);
      staffBookings = staffBookingsData;
      emit(GetStaffBookingSuccess(staffBookings));
    }catch(e){
      emit(GetStaffBookingError(e.toString()));
    }
   }


   void searchBookingByDate(String date){
       if(date.isEmpty){
        emit(GetStaffBookingSuccess(staffBookings));
       }else{
         List<Booking> result = staffBookings.where((booking) => booking.date  == date).toList();
        emit(GetSearchedBookings(result));
       }
   }

   void searchBookingsByStatus(String status){
     List<Booking>   result = staffBookings.where((booking) => booking.status == status).toList();
     emit(GetSearchedBookings(result));
   }

  






}