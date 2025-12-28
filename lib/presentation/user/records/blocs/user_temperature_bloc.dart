import 'package:degesh/data/models/temperature.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/user/records/blocs/user_temperature_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserTemperatureBloc extends Cubit<UserTemperatureStates>{
  final RecordRepo recordRepo;
  UserTemperatureBloc({required this.recordRepo}) : super(UserTemperatureInitial());

  List<Temperature> _temperatures = [];
  List<Temperature> get temperatures => _temperatures;


  void getUserTemperatures(String uid) async{
    try{
      emit(GettingUserTemperature());
      Map<String,dynamic>? responseData = await recordRepo.getUserTemperature(uid);
      if(responseData!["status"] == true){
        _temperatures = responseData["temperatures"];
        emit(GettingUserTemperatureSuccess(responseData["temperatures"]));
      }else{
        emit(GettingUserTemperatureSuccess(_temperatures));
      }
    }catch(e){
      emit(GettingUserTemperatureError(e.toString()));
    }
  }



  void addTemperature(Temperature temperature) async{
    try{
      emit(AddingTemperature());
      Temperature responseData = await recordRepo.saveNewTemperature(temperature);
      _temperatures.add(responseData);
      emit(AddingTemperatureSuccess());
    }catch(e){
      emit(AddingTemperatureError(e.toString()));
    }
      }


    removeTemperature(int temperatureIndex){
      _temperatures.removeAt(temperatureIndex);
      emit(GettingUserTemperatureSuccess(_temperatures));
    }

}