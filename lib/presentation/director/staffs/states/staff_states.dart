import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/education.dart';
import 'package:degesh/data/models/schedule.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/data/models/work_experience.dart';
import 'package:degesh/presentation/general/serviceproviders/states/staff_details_states.dart';

abstract class StaffStates{}
class StaffIniitial extends StaffStates{}
class GettingStaffs extends StaffStates{}
class GetStaffError extends StaffStates{
  final String message;
  GetStaffError(this.message);
}

class GetStaffSuccess extends StaffStates{
  final List<Staff> staffs;
  GetStaffSuccess(this.staffs);
}



