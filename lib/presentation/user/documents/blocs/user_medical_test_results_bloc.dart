import 'package:degesh/data/models/test_result.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/user/documents/states/user_medical_test_results_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserMedicalTestResultsBloc extends Cubit<UserMedicalTestResultsStates>{
  final RecordRepo recordRepo;

  UserMedicalTestResultsBloc({required this.recordRepo}) : super(UserMedicalTestResultsInitial());

  List<TestResult> testResults = [];

  void getTestResults(String uid) async{
    try{
      emit(GettingUserMedicalTestResults());
      List<TestResult> userTestResults = await recordRepo.getTestResults(uid);
      testResults = userTestResults;
      emit(GetUserMedicalTestResultsSuccess(testResults));
    }catch(e){
      emit(GetUserMedicalTestResultsError(e.toString()));
    }
  }



  addTestResult(TestResult testResult){
    testResults.add(testResult);
    emit(GetUserMedicalTestResultsSuccess(testResults));
  }
  
}