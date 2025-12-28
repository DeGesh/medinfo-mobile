import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/booking.dart';

abstract class StaffUserBookingStates{}
class StaffUserBookingInitial extends StaffUserBookingStates{}
class VerifyingPhoneNumber extends StaffUserBookingStates{}
class VerifyPhoneNumberError extends StaffUserBookingStates{
  final String message;
  VerifyPhoneNumberError(this.message);
}

class VerifyPhoneNumberSuccess extends StaffUserBookingStates{
  final AppUser user;
  VerifyPhoneNumberSuccess(this.user);
}

class SavingBooking extends StaffUserBookingStates{}
class SaveBookingError extends StaffUserBookingStates{
  final String message;
  SaveBookingError(this.message);
}

class SaveBookingSuccess extends StaffUserBookingStates{
  final Booking booking;
  SaveBookingSuccess(this.booking);
}