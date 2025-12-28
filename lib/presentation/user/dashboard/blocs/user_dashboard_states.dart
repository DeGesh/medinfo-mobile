
import 'package:degesh/data/models/booking.dart';
import 'package:degesh/data/models/booking_appointment.dart';
import 'package:degesh/data/models/feed.dart';
import 'package:degesh/data/models/organization.dart';

abstract class UserDashboardStates{}
class DashboardInitial extends UserDashboardStates{}
class PageLoading extends UserDashboardStates{}
class PageLoadingError extends UserDashboardStates{
  final String message;
  PageLoadingError(this.message);
}
class PageLoaded extends UserDashboardStates{
  final int unreadMessages;
  final int pendingNotifications;
  final BookingAppointment? latestAppointment;
  final Booking? latestBooking;
  final List<Organization> serviceProviders;
  final List<Feed> feeds;
  PageLoaded(this.unreadMessages,this.pendingNotifications,this.latestAppointment,this.latestBooking,this.serviceProviders,this.feeds);
}