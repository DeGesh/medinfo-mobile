import 'package:degesh/data/models/user_medical_detail.dart';

abstract class UserRecordStates{}
class RecordInitial extends UserRecordStates{}

//consent
class GettingConsent extends UserRecordStates{}
class GettingConsentError extends UserRecordStates{
 final String message;
 GettingConsentError(this.message);
}
class GettingConsentSuccess extends UserRecordStates{
  final List consentList;
  GettingConsentSuccess(this.consentList);
}


//allergy
class AddingAllergy extends UserRecordStates{}
class AddingAllergyError extends UserRecordStates{
  final String message;
  AddingAllergyError(this.message);
}
class AddingAllergySuccess extends UserRecordStates{}


//medical details
class GettingMedicalDetails extends UserRecordStates{}
class GettingMedicalDetailsError extends UserRecordStates{
  final String message;
  GettingMedicalDetailsError(this.message);
}
class GettingMedicalDetailsSuccess extends UserRecordStates{
  final UserMedicalDetail medicalDetails;
  GettingMedicalDetailsSuccess(this.medicalDetails);
}




