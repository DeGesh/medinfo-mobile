import 'package:degesh/data/models/sugar_level.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/user/records/blocs/user_sugar_level_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserSugarLevelBloc extends Cubit<UserSugarLevelStates>{
  final RecordRepo recordRepo;
  UserSugarLevelBloc({required this.recordRepo}) : super(UserSugarLevelInitial());
  List<SugarLevel> _sugarLevels = [];
  List<SugarLevel> get sugarLevels => _sugarLevels;


  void getUserSugarLevels(String uid) async{
    try{
      emit(GettingUserSugarLevel());
      Map<String,dynamic>? responseData = await recordRepo.getUserSugarLevel(uid);
      if(responseData!["status"] == true){
        _sugarLevels = responseData["sugar levels"];
        emit(GettingUserSugarLevelSuccess(responseData["sugar levels"]));
      }else{
        emit(GettingUserSugarLevelSuccess(_sugarLevels));
      }
    }catch(e){
      emit(GettingUserSugarLevelError(e.toString()));
    }
  }


  void addNewSugarLevel(SugarLevel sugarLevel) async{
    try{
      emit(AddingUserSugarLevel());
      SugarLevel responseData = await recordRepo.saveNewSugarLevel(sugarLevel);
      _sugarLevels.add(responseData);
      emit(AddingUserSugarLevelSuccess());
    }catch(e){
      emit(AddingUserSugarLevelError(e.toString()));
    }
  }



  removeSugarLevel(int sugarLevelIndex){
    _sugarLevels.removeAt(sugarLevelIndex);
    emit(GettingUserSugarLevelSuccess(_sugarLevels));
  }



}