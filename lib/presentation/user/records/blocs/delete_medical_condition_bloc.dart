import 'package:degesh/data/models/medical_condition.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/user/records/blocs/delete_medical_condition_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeleteMedicalConditionBloc extends Cubit<DeleteMedicalConditionStates>{
  final RecordRepo recordRepo;
  DeleteMedicalConditionBloc({required this.recordRepo}) : super(DeleteMedicalConditionInitial());

  void deleteMedicalCondition(MedicalCondition condition, int medicalConditionIndex) async{
    try{
      emit(DeletingMedicalCondition());
      String responseData = await recordRepo.deleteMedicalCondition(condition);
      if(responseData == "medical condition deleted successfully"){
        emit(DeleteMedicalConditionSuccess(medicalConditionIndex));
      }else{
        emit(DeleteMedicalConditionError("data could not be processed, please try again later"));
      }
    }catch(e){
      emit(DeleteMedicalConditionError(e.toString()));
    }
  }
}