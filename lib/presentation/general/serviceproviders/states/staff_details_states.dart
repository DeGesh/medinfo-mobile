import 'package:degesh/data/models/education.dart';
import 'package:degesh/data/models/schedule.dart';
import 'package:degesh/data/models/work_experience.dart';

abstract class StaffDetailsStates{}
class StaffDetailsInitial extends StaffDetailsStates{}
class GettingStaffDetails extends StaffDetailsStates{}
class GetStaffDetailsError extends StaffDetailsStates{
  final String message;
  GetStaffDetailsError(this.message);
}

class GetStaffDetailsSuccess extends StaffDetailsStates{
  final List<Education> staffEducation;
  final List<Schedule> staffSchedules;
  final List<WorkExperience> workExperience;
  GetStaffDetailsSuccess(this.staffEducation,this.staffSchedules,this.workExperience);
}