import 'package:degesh/data/models/app_user.dart';
abstract class BookedUserDetailsStates{}
class BookedUserDetailsInitial extends BookedUserDetailsStates{}
class GettingBookedUserDetails extends BookedUserDetailsStates{}
class GetBookedUserDetailsError extends BookedUserDetailsStates{
  final String message;
  GetBookedUserDetailsError(this.message);
}

class GetBookedUserDetailsSuccess extends BookedUserDetailsStates{
  final AppUser user;
  final AppUser staffUser;
  GetBookedUserDetailsSuccess(this.user,this.staffUser);
}