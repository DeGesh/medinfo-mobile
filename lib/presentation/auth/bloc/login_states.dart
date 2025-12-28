import 'package:degesh/data/models/app_user.dart';

abstract class LoginStates{}
class PageInitial extends LoginStates{}
class LoggingUser extends LoginStates{}
class LoggingUserSuccess extends LoginStates{
  final AppUser user;
  LoggingUserSuccess(this.user);
}
class LoggingUserError extends LoginStates{
  final String message;
  LoggingUserError(this.message);
}