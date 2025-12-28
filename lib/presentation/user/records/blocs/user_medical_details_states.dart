abstract class UserMedicalDetailsStates{}



class UserMedicalDetailsInitial extends UserMedicalDetailsStates{}
class SavingMedicalDetails extends UserMedicalDetailsStates{}
class SavingMedicalDetailsError extends UserMedicalDetailsStates{
  final String message;
  SavingMedicalDetailsError(this.message);
}
class SavaingMedicalDetailsSuccess extends UserMedicalDetailsStates{}


class UpdatingMedicalDetail extends UserMedicalDetailsStates{}
class UpdatingMedicalDetailError extends UserMedicalDetailsStates{
  final String message;
  UpdatingMedicalDetailError(this.message);
}
class UpdatingMedicalDetailsSuccess extends UserMedicalDetailsStates{}