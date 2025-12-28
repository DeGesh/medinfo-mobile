import 'package:degesh/data/models/prescription.dart';

abstract class AddPrescriptionStates{}
class AddPrescriptionInitial extends AddPrescriptionStates{}
class AddingPrescription extends AddPrescriptionStates{}
class AddPrescriptionError extends AddPrescriptionStates{
  String message;
  AddPrescriptionError(this.message);
}

class AddPrescriptionSuccess extends AddPrescriptionStates{
  final Prescription prescription;
  AddPrescriptionSuccess(this.prescription);
}
