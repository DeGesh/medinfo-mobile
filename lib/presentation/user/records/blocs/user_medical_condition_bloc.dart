import 'package:degesh/data/models/medical_condition.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/user/records/blocs/user_medical_condition_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserMedicalConditionBloc extends Cubit<UserMedicalConditionStates>{
  final RecordRepo recordRepo;
  UserMedicalConditionBloc({required this.recordRepo}) : super(UserMedicalConditionInitial());
  List<MedicalCondition> conditions = [];


  void getMedicalConditions(String uid) async{
    try{
      emit(GettingUserMedicalCondition());
      List<MedicalCondition> conditions = await recordRepo.getMedicalConditions(uid);
      conditions = conditions;
      emit(GetUserMedicalConditionSuccess(conditions));
    }catch(e){
      emit(GetUserMedicalConditionError(e.toString()));
    }
  }


  addMedicalCondition(MedicalCondition condition){
    conditions.add(condition);
    emit(GetUserMedicalConditionSuccess(conditions));
  }

  removeMedicalCondition(int medicalConditionIndex){
    conditions.removeAt(medicalConditionIndex);
    emit(GetUserMedicalConditionSuccess(conditions));
  }


  



}