import 'package:degesh/data/models/prescription.dart';

abstract class UserPrescriptionStates{}
class UserPrescriptionInitial extends UserPrescriptionStates{}
class GettingUserPrescription extends UserPrescriptionStates{}
class GetUserPrescriptionError extends UserPrescriptionStates{
  final String message;
  GetUserPrescriptionError(this.message);
}

class GetUserPrescriptionSuccess extends UserPrescriptionStates{
  final List<Prescription> prescriptions;
  GetUserPrescriptionSuccess(this.prescriptions);
}