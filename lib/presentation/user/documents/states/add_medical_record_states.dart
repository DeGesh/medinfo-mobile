import 'package:degesh/data/models/medical_records.dart';

abstract class AddMedicalRecordStates{}
class AddMedicalRecordInitial extends AddMedicalRecordStates{}
class AddingMedicalRecord extends AddMedicalRecordStates{}
class AddMedicalRecordError extends AddMedicalRecordStates{
  final String message;
  AddMedicalRecordError(this.message);
}

class AddMedicalRecordSuccess extends AddMedicalRecordStates{
  MedicalRecord record;
  AddMedicalRecordSuccess(this.record);
}