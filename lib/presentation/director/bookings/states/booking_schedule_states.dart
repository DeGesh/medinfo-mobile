import 'package:degesh/data/models/schedule.dart';

abstract class BookingScheduleStates{}
class BookingScheduleInitial extends BookingScheduleStates{}
class GettingSchedules extends BookingScheduleStates{}
class GetSchedulesError extends BookingScheduleStates{
  final String message;
  GetSchedulesError(this.message);
}

class GetSchedulesSuccess extends BookingScheduleStates{
  final List<Schedule> staffSchedules;
  GetSchedulesSuccess(this.staffSchedules);
}