import 'package:degesh/data/models/blood_pressure.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/user/records/blocs/delete_blood_pressure_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeleteBloodPressureBloc extends Cubit<DeleteBloodPressureStates>{
  final RecordRepo recordRepo;
  DeleteBloodPressureBloc({required this.recordRepo}) : super(DeleteBloodPressureInitial());


  void deleteBloodPressure(BloodPressure bloodPressure,int bloodPressureIndex) async{
    try{
      emit(DeletingBloodPressure());
      String responseData = await recordRepo.deleteBloodPressure(bloodPressure);
      if(responseData == "blood pressure deleted successfully"){
        emit(DeleteBloodPressureSuccess(bloodPressureIndex));
      }else{
        emit(DeleteBloodPressureError("blood pressure could not be deleted,please try again"));
      }
    }catch(e){
      emit(DeleteBloodPressureError(e.toString()));
    }
  }
}