abstract class DeleteMedicalConditionStates{}
class DeleteMedicalConditionInitial extends DeleteMedicalConditionStates{}
class DeletingMedicalCondition extends DeleteMedicalConditionStates{}
class DeleteMedicalConditionError extends DeleteMedicalConditionStates{
  final String message;
  DeleteMedicalConditionError(this.message);
}

class DeleteMedicalConditionSuccess extends DeleteMedicalConditionStates{
  final int medicalConditionIndex;
  DeleteMedicalConditionSuccess(this.medicalConditionIndex);
}