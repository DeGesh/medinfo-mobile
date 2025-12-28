import 'package:degesh/data/models/weight.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/user/records/blocs/delete_weight_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeleteWeightBloc extends Cubit<DeleteWeightStates>{
  final RecordRepo recordRepo;
  DeleteWeightBloc({required this.recordRepo}) : super(DeleteWeightInitial());

    void deleteWeight(Weight weight,int weightIndex) async{
    try{
      emit(DeletingWeight());
      String responseData = await recordRepo.deleteWeight(weight);
      if(responseData == "weight deleted successfully"){
     
        emit(DeleteWeightSuccess(weightIndex));
      }
    }catch(e){
      emit(DeleteWeightError(e.toString()));
    }
   }
}