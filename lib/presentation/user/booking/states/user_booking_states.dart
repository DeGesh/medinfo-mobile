import 'package:degesh/data/models/booking.dart';
import 'package:degesh/data/models/organization.dart';

abstract class UserBookingStates{}
class UserBookingInitial extends UserBookingStates{}
class GettingUserBookings extends UserBookingStates{}
class GetUserBookingError extends UserBookingStates{
  final String message;
  GetUserBookingError(this.message);
}

class GetUserBookingSuccess extends UserBookingStates{
  final List<Booking> bookings;
  GetUserBookingSuccess(this.bookings);
}


class GettingProviders extends UserBookingStates{}
class GetProvidersError extends UserBookingStates{
final String message;
GetProvidersError(this.message);
}

class GetProvidersSuccess extends UserBookingStates{
  final List<Organization> providers;
  GetProvidersSuccess(this.providers);
}



class SavingBooking extends UserBookingInitial{}
class SaveBookingError extends UserBookingStates{
  final String message;
  SaveBookingError(this.message);
}

class SaveBookingSuccess extends UserBookingStates{
  final String successMessage;
  SaveBookingSuccess(this.successMessage);
}