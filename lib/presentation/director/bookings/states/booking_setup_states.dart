import 'package:degesh/data/models/staff.dart';

abstract class BookingSetupStates{}
 class BookingSetupInitial extends BookingSetupStates{}
 class GettingBookingSetup extends BookingSetupStates{}
 class GetBookingSetupError extends BookingSetupStates{
  final String message;
  GetBookingSetupError(this.message);
 }

 class GetBookingSetupSuccess extends BookingSetupStates{
  final List<Staff> staffs;
  GetBookingSetupSuccess(this.staffs);
 }


 