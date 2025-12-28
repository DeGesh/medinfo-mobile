import 'package:degesh/data/models/app_user.dart';

abstract class DirectorPatientStates{}
class DirectorPatientInitial extends DirectorPatientStates{}
class GettingPatientDetails extends DirectorPatientStates{}
class GetPatientError extends DirectorPatientStates{
  final String message;
  GetPatientError(this.message);
}

class GetPatientSuccess extends DirectorPatientStates{
  final AppUser userDetails;
  GetPatientSuccess(this.userDetails);
}