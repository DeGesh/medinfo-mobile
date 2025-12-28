import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/education.dart';
import 'package:degesh/data/models/schedule.dart';
import 'package:degesh/data/models/work_experience.dart';

abstract class DirectorStaffDetailsStates{}
class DirectorStaffDetailsInitial extends DirectorStaffDetailsStates{}
class GettingStaffUserDetails extends DirectorStaffDetailsStates{}
class GetStaffUserDetailsError extends DirectorStaffDetailsStates{
  final String message;
  GetStaffUserDetailsError(this.message);
}
class GetStaffUserDetailsSuccess extends DirectorStaffDetailsStates{
  final AppUser staffUserDetails;
  final int totalPatients;
  final int totalBookings;
  List<Education> staffEducation;
  List<Schedule> staffSchedules;
  List<WorkExperience> staffWorkExperience;
  GetStaffUserDetailsSuccess(this.staffUserDetails,this.totalBookings,this.totalPatients,this.staffEducation,this.staffSchedules,this.staffWorkExperience);

}