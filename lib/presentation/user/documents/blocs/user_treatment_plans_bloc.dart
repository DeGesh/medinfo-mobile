import 'package:degesh/data/models/treatment_plan.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/user/documents/states/user_treatment_plans_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserTreatmentPlansBloc extends Cubit<UserTreatmentPlansStates>{
  final RecordRepo recordRepo;
  UserTreatmentPlansBloc({required this.recordRepo}) : super(UserTreatmentPlansInitial());

  List<TreatmentPlan> treatmentPlans = [];


  void getTreatmentPlans(String uid) async{
    try{
      emit(GettingUserTreatmentPlans());
      List<TreatmentPlan> userTreatmentPlans = await recordRepo.getTreatmentPlans(uid);
      treatmentPlans = userTreatmentPlans;
      emit(GetUserTreatmentPlansSuccess(treatmentPlans));
    }catch(e){
      emit(GetUserTreatmentPlansError(e.toString()));
    }
  }


   addTreatmentPlan(TreatmentPlan treatmentPlan){
    treatmentPlans.add(treatmentPlan);
    emit(GetUserTreatmentPlansSuccess(treatmentPlans));
   }


}