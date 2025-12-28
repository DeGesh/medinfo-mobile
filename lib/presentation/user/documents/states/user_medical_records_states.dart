import 'package:degesh/data/models/medical_records.dart';

abstract class UserMedicalRecordsStates{}
class UserMedicalRecordsInitial extends UserMedicalRecordsStates{}
class GettingUserMedicalRecords extends UserMedicalRecordsStates{}
class GetUserMedicalRecordsError extends UserMedicalRecordsStates{
  final String message;
  GetUserMedicalRecordsError(this.message);
}

class GetUserMedicalRecordsSuccess extends UserMedicalRecordsStates{
  final List<MedicalRecord> records;
  GetUserMedicalRecordsSuccess(this.records);
}