abstract class DirectorStaffScheduleStates{}
class DirectorStaffScheduleInitial extends DirectorStaffScheduleStates{}
class DeletingStaffSchedule extends DirectorStaffScheduleStates{}
class DeleteStaffScheduleError extends DirectorStaffScheduleStates{
  final String message;
  DeleteStaffScheduleError(this.message);
}

class DeleteStaffScheduleSuccess extends DirectorStaffScheduleStates{
  final int scheduleIndex;
  DeleteStaffScheduleSuccess(this.scheduleIndex);
}