import 'package:degesh/data/models/treatment_plan.dart';

abstract class AddTreatmentPlanStates{}
class AddTreatmentPlanInitial extends AddTreatmentPlanStates{}
class AddingTreatmentPlan extends AddTreatmentPlanStates{}
class AddTreatmentPlanError extends AddTreatmentPlanStates{
  final String message;
  AddTreatmentPlanError(this.message);
}
class AddTreatmentPlanSuccess extends AddTreatmentPlanStates{
  final TreatmentPlan treatmentPlan;
  AddTreatmentPlanSuccess(this.treatmentPlan);
}