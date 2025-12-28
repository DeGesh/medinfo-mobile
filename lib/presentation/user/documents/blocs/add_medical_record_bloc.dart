import 'dart:io';

import 'package:degesh/data/models/medical_records.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/domain/repositories/storage_repo.dart';
import 'package:degesh/presentation/user/documents/states/add_medical_record_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddMedicalRecordBloc extends Cubit<AddMedicalRecordStates>{
  final RecordRepo recordRepo;
  final StorageRepo storageRepo;
  AddMedicalRecordBloc({required this.recordRepo,required this.storageRepo}) : super(AddMedicalRecordInitial());

  void addMedicalRecord(MedicalRecord record,File? file,String? filename) async{
    try{
      emit(AddingMedicalRecord());
      if(file != null){
        Map<String,dynamic> uploadResponse = await storageRepo.uploadDocument(filename!, file);
        if(uploadResponse["status"] == true){
          String documentUrl = uploadResponse["documenturl"];
          MedicalRecord finalRecord = record.copyWith(documentUrl: documentUrl);
          MedicalRecord responseData = await recordRepo.addMedicalRecord(finalRecord);
          emit(AddMedicalRecordSuccess(responseData));
        }else{
          emit(AddMedicalRecordError(uploadResponse["message"]));
        }
      }else{
        MedicalRecord responseData = await recordRepo.addMedicalRecord(record);
         emit(AddMedicalRecordSuccess(responseData));
      }

    }catch(e){
      emit(AddMedicalRecordError(e.toString()));
    }
  }
}