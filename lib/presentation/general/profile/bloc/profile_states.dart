import 'package:degesh/data/models/app_user.dart';

abstract class ProfileStates{}

class ProfileInitial extends ProfileStates{}
class UpdatingProfile extends ProfileStates{}
class UpdatingProfileError extends ProfileStates{
  final String message;
  UpdatingProfileError(this.message);
}
class ProfileUpdated extends ProfileStates{
  final AppUser user;
  ProfileUpdated(this.user);
}