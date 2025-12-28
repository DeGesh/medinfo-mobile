import 'package:degesh/data/models/blood_pressure.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/user/records/blocs/user_blood_pressure_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserBloodPressureBloc extends Cubit<UserBloodPressureStates>{
  final RecordRepo recordRepo;
  UserBloodPressureBloc({required this.recordRepo}) : super(BloodPressureInitial());

   List<BloodPressure> _bloodPressures = [];
   List<BloodPressure> get bloodPressures => _bloodPressures;


   void getBloodPressures(String uid) async{
    try{
      emit(GettingBloodPressures());
      Map<String,dynamic>? responseData = await recordRepo.getUserBloodPressure(uid);
      if(responseData!["status"] == false){
        emit(GettingBloodPressureSuccess(bloodPressures));
      }else{
        _bloodPressures = responseData["blood pressures"];
        emit(GettingBloodPressureSuccess(responseData["blood pressures"]));
      }
    }catch(e){
      emit(GettingBloodPressureError(e.toString()));
    }
   }



   void addBloodPressure(BloodPressure bloodPressure) async{
    try{
      emit(AddingBloodPressure());
      BloodPressure responseData = await recordRepo.saveNewBloodPressure(bloodPressure);
      _bloodPressures.add(responseData);
      emit(AddingBloodPressureSuccess());
    }catch(e){
      emit(AddingBloodPressureError(e.toString()));
    }
       }



       removeBloodPressure(int indexOfBloodPressure){
        _bloodPressures.removeAt(indexOfBloodPressure);
        emit(GettingBloodPressureSuccess(_bloodPressures));
       }


}