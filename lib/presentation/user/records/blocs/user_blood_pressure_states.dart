import 'package:degesh/data/models/blood_pressure.dart';

abstract class UserBloodPressureStates{}
class BloodPressureInitial extends UserBloodPressureStates{}
class GettingBloodPressures extends UserBloodPressureStates{}
class GettingBloodPressureError extends UserBloodPressureStates{
  final String message;
  GettingBloodPressureError(this.message);
}
class GettingBloodPressureSuccess extends UserBloodPressureStates{
  final List<BloodPressure> bloodPressures;
  GettingBloodPressureSuccess(this.bloodPressures);
}


class AddingBloodPressure extends UserBloodPressureStates{}
class AddingBloodPressureError extends UserBloodPressureStates{
  final String message;
  AddingBloodPressureError(this.message);
}

class AddingBloodPressureSuccess extends UserBloodPressureStates{}