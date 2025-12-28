import 'package:degesh/data/models/temperature.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/user/records/blocs/delete_temperature_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeleteTemperatureBloc extends Cubit<DeleteTemperatureStates>{
  final RecordRepo recordRepo;
  DeleteTemperatureBloc({required this.recordRepo}) : super(DeleteTemperatureInitial());

  void DeleteTemperature(Temperature temperature,int temperatureIndex) async{
    try{
      emit(DeletingTemperature());
      String responseData = await recordRepo.DeleteTemperature(temperature);
      if(responseData == "temperature deleted successfully"){
        emit(DeleteTemperatureSuccess(temperatureIndex));
      }else{
        emit(DeleteTemperatureError("data could not be deleted, please try again later"));
      }
    }catch(e){
      emit(DeleteTemperatureError(e.toString()));
    }
  }
}