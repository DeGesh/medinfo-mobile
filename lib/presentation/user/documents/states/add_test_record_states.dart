import 'package:degesh/data/models/test_result.dart';

abstract class AddTestRecordStates{}
class AddTestRecordInitial extends AddTestRecordStates{}
class AddingTestRecord extends AddTestRecordStates{}
class AddTestRecordError extends AddTestRecordStates{
  final String message;
  AddTestRecordError(this.message);
}

class AddTestRecordSuccess extends AddTestRecordStates{
  TestResult testResult;
  AddTestRecordSuccess(this.testResult);
}