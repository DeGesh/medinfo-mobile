import 'package:degesh/data/models/app_user.dart';

abstract class StaffUserDetailsStates{}
class StaffInitial extends StaffUserDetailsStates{}
class GettingStaffUserDetails extends StaffUserDetailsStates{}
class GetStaffUserDetailsError extends  StaffUserDetailsStates{
  final String message;
  GetStaffUserDetailsError(this.message);
}

class GetStaffUserDetailsSuccess extends StaffUserDetailsStates{
  final AppUser staffUser;
  GetStaffUserDetailsSuccess(this.staffUser);
}