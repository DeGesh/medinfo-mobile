import 'package:degesh/data/models/medical_condition.dart';

abstract class UserMedicalConditionStates{}

class UserMedicalConditionInitial extends UserMedicalConditionStates{}
class GettingUserMedicalCondition extends UserMedicalConditionStates{}
class GetUserMedicalConditionError extends  UserMedicalConditionStates{
  final String message;
  GetUserMedicalConditionError(this.message);
}
class GetUserMedicalConditionSuccess extends UserMedicalConditionStates{
  final List<MedicalCondition> conditions;
  GetUserMedicalConditionSuccess(this.conditions);
}


