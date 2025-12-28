import 'package:degesh/data/models/medical_condition.dart';

abstract class AddMedicalConditionStates {}
class AddMedicalConditionInitial extends AddMedicalConditionStates{}

class AddingUserMedicalCondition extends AddMedicalConditionStates{}
class AddUserMedicalConditionError extends AddMedicalConditionStates{
  final String message;
  AddUserMedicalConditionError(this.message);
}

class AddUserMedicalConditionSuccess extends AddMedicalConditionStates{
  final MedicalCondition condition;
  AddUserMedicalConditionSuccess(this.condition);
}