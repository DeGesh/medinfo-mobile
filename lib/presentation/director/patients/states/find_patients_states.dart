import 'package:degesh/data/models/app_user.dart';

abstract class FindPatientsStates{}
class FindPatientsInitial extends FindPatientsStates{}
class GettingUsers extends FindPatientsStates{}
class GetUsersError extends FindPatientsStates{
  final String message;
  GetUsersError(this.message);
}

class GetUsersSuccess extends FindPatientsStates{
  List<AppUser> users;
  List<String> countries;
  String country;
  GetUsersSuccess(this.users,this.countries,this.country);
}

class SearchUsers extends FindPatientsStates{
  List<AppUser> users;
  List<String> countries;
  String country;
  SearchUsers(this.users,this.countries,this.country);
}