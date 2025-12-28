import 'package:degesh/data/models/medical_condition.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/user/records/blocs/add_medical_condition_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddMedicalConditionBloc extends Cubit<AddMedicalConditionStates>{
  final RecordRepo recordRepo;
  AddMedicalConditionBloc({required this.recordRepo}) : super(AddMedicalConditionInitial());

   void addMedicalCondition(MedicalCondition medicalCondition) async{
    try{
      emit(AddingUserMedicalCondition());
      MedicalCondition responseData = await recordRepo.addMedicalCondition(medicalCondition);
      emit(AddUserMedicalConditionSuccess(responseData));
    }catch(e){
      emit(AddUserMedicalConditionError(e.toString()));
    }
   }
}