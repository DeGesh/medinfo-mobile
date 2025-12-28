import 'package:degesh/data/models/booking.dart';
import 'package:degesh/data/models/feed.dart';
import 'package:degesh/data/models/organization.dart';

abstract class DirectorDashboardStates{}
class DirectorDashboardInitial extends DirectorDashboardStates{}
class GettingDirectorData extends DirectorDashboardStates{}
class GetDirectorDataError extends DirectorDashboardStates{
  final String message;
  GetDirectorDataError(this.message);
}

class NotRegistered extends DirectorDashboardStates{
 final  String message;
  NotRegistered(this.message);
}

class Registered extends DirectorDashboardStates{
  final String message;
  Registered(this.message);
}

class Confirmed extends DirectorDashboardStates{
  final String message;
  Confirmed(this.message);
}

class Active extends DirectorDashboardStates{
  int totalStaffs;
  int totalBookings;
  List<Booking> recentBookings;
  Organization organization;
  Active(this.recentBookings,this.totalBookings,this.totalStaffs,this.organization);
}

class Expired extends DirectorDashboardStates{
  final String message;
  Expired(this.message);
}