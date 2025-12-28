import 'package:degesh/data/models/weight.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/user/records/blocs/user_weight_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserWeightBloc extends Cubit<UserWeightStates>{
  final RecordRepo recordRepo;
  UserWeightBloc({required this.recordRepo}) : super(UserWeightInitial());
  double _userHeight  = 0;
  List<Weight> _weights = [];
  double get userHeight => _userHeight;
  List<Weight> get  weights => _weights;


  void getWeights(String uid) async{
    try{
      emit(GettingWeight());
      Map<String,dynamic>? responseData = await recordRepo.getUserWeight(uid);
      if(responseData!["status"] != false){
       _weights = responseData["weights"];
       _userHeight = responseData["height"];
       emit(GettingWeightSuccess(weights,userHeight));
      }else
      emit(GettingWeightSuccess(weights,userHeight));
    }catch(e){
      emit(GettingWeightError(e.toString()));
    }
  }



  void savingWeight(Weight weight) async{
    try{
      emit(AddingWeight());
      Weight responseData = await recordRepo.saveNewWeight(weight);
      _weights.add(responseData);
      emit(AddingWeightSuccess());
    }catch(e){
      emit(AddingWeightError(e.toString()));
    }
  }



   removeWeight(weightIndex){
    _weights.removeAt(weightIndex);
    emit(GettingWeightSuccess(weights, _userHeight));
   }






}