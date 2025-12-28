import 'package:degesh/data/models/app_user.dart';

abstract class AuthStates{}
 
class AuthInitial extends AuthStates{}
class Authenticated extends AuthStates{
  AppUser user;
  Authenticated(this.user);
}
class UnAuthenticated extends AuthStates{}
