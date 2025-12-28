import 'package:degesh/data/models/test_result.dart';

abstract class UserMedicalTestResultsStates{}
class UserMedicalTestResultsInitial extends UserMedicalTestResultsStates{}
class GettingUserMedicalTestResults extends UserMedicalTestResultsStates{}
class GetUserMedicalTestResultsError extends UserMedicalTestResultsStates{
  final String message;
  GetUserMedicalTestResultsError(this.message);
}

class GetUserMedicalTestResultsSuccess extends UserMedicalTestResultsStates{
  List<TestResult> testResults;
  GetUserMedicalTestResultsSuccess(this.testResults);
}