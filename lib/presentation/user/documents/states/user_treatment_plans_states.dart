import 'package:degesh/data/models/treatment_plan.dart';

abstract class UserTreatmentPlansStates{}
class UserTreatmentPlansInitial extends UserTreatmentPlansStates{}
class GettingUserTreatmentPlans extends UserTreatmentPlansStates{}
class GetUserTreatmentPlansError extends UserTreatmentPlansStates{
  final String message;
  GetUserTreatmentPlansError(this.message);
}

class GetUserTreatmentPlansSuccess extends UserTreatmentPlansStates{
  final List<TreatmentPlan> treatmentPlans;
  GetUserTreatmentPlansSuccess(this.treatmentPlans);
}