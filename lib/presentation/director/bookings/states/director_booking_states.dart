import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/booking.dart';

abstract class DirectorBookingStates{}
class DirectorBookingInitial extends DirectorBookingStates{}
class GettingBookings extends DirectorBookingStates{}
class GetBookingError extends DirectorBookingStates{
  final String message;
  GetBookingError(this.message);
}

class GetBookingSuccess extends DirectorBookingStates{
  final List<Booking> bookings;
  GetBookingSuccess(this.bookings);
}

class SearchBooking extends DirectorBookingStates{
  final List<Booking> bookings;
  SearchBooking(this.bookings);
}


