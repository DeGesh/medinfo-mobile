import 'package:degesh/data/models/sugar_level.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/user/records/blocs/delete_sugar_level_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeleteSugarLevelBloc extends Cubit<DeleteSugarLevelStates>{
  final RecordRepo recordRepo;

  DeleteSugarLevelBloc({required this.recordRepo}) : super(DeleteSugarLevelInitial());

  void deleteSugarLevel(SugarLevel sugarLevel,int sugarLevelIndex) async{
    try{
      emit(DeletingSugarLevel());
      String responseData = await recordRepo.deleteSugarLevel(sugarLevel);
      if(responseData == "sugar level deleted successfully"){
        emit(DeleteSugarLevelSuccess(sugarLevelIndex));
      }else{
        emit(DeleteSugarLevelError("sugar level could not be deleted,please try again"));
      }
    }catch(e){
      emit(DeleteSugarLevelError(e.toString()));
    }
  }
}