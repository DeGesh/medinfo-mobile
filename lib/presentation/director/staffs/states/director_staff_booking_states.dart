import 'package:degesh/data/models/booking.dart';

abstract class DirectorStaffBookingStates{}
class DirectorStaffBookingInitial extends DirectorStaffBookingStates{}
class GettingStaffBooking extends DirectorStaffBookingStates{}
class GetStaffBookingError extends DirectorStaffBookingStates{
  final String message;
  GetStaffBookingError(this.message);
}

class GetStaffBookingSuccess extends DirectorStaffBookingStates{
  final List<Booking> staffBookings;
  GetStaffBookingSuccess(this.staffBookings);
}



class GetSearchedBookings extends DirectorStaffBookingStates{
  final List<Booking> searchedBookings;
  GetSearchedBookings(this.searchedBookings);
}



