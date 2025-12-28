import 'dart:io';

import 'package:degesh/data/models/test_result.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/domain/repositories/storage_repo.dart';
import 'package:degesh/presentation/user/documents/states/add_test_record_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddTestRecordBloc extends Cubit<AddTestRecordStates>{
  final RecordRepo recordRepo;
  final StorageRepo storageRepo;
  AddTestRecordBloc({required this.recordRepo,required this.storageRepo}) : super(AddTestRecordInitial());

  void addTestRecord(TestResult testResult,File? file,String? filename) async{
    try{
      emit(AddingTestRecord());
      if(file != null){
        Map<String,dynamic> uploadFileResponse = await storageRepo.uploadDocument(filename!, file);
        if(uploadFileResponse["status"] == true){
          String documentUrl = uploadFileResponse["documenturl"];
          TestResult finalTestResult = testResult.copyWith(documentUrl:documentUrl);
          TestResult responseData = await recordRepo.addTestResult(finalTestResult);
          emit(AddTestRecordSuccess(responseData));
        }else{
          emit(AddTestRecordError("test result could not be uploaded,please try again later"));
        }
      }else{
          TestResult responseData = await recordRepo.addTestResult(testResult);
          emit(AddTestRecordSuccess(responseData));
        }


    }catch(e){
      emit(AddTestRecordError(e.toString()));
    }
  }
}