import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/data/models/staff.dart';

abstract class BookingCardStates{}
class BookingCardInitial extends BookingCardStates{}
class GettingBookingCardDetails extends BookingCardStates{}
class GetBookingCardDetailsError extends BookingCardStates{
  final String message;
  GetBookingCardDetailsError(this.message);
}

class GetBookingCardDetailsSuccess extends BookingCardStates{
  final Staff staffDetails;
  final AppUser staffUserDetails;
  final Organization provider;
  final AppUser user;
  GetBookingCardDetailsSuccess(this.provider,this.staffDetails,this.staffUserDetails,this.user);
}
