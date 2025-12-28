import 'package:degesh/data/models/treatment_plan.dart';
import 'package:degesh/data/models/treatment_plan_step.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/user/documents/states/add_treatment_plan_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddTreatmentPlanBloc extends Cubit<AddTreatmentPlanStates>{
  final RecordRepo recordRepo;
  AddTreatmentPlanBloc({required this.recordRepo}) : super(AddTreatmentPlanInitial());

  void addTreatmentPlan(TreatmentPlan treatmentPlan,List<TreatmentPlanStep> steps) async{
    try{
      emit(AddingTreatmentPlan());
      TreatmentPlan responseData = await recordRepo.addTreatmentPlan(treatmentPlan, steps);
      emit(AddTreatmentPlanSuccess(responseData));
    }catch(e){
      emit(AddTreatmentPlanError(e.toString()));
    }
  }
}