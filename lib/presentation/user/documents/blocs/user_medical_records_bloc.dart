import 'package:degesh/data/models/medical_records.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/user/documents/states/user_medical_records_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserMedicalRecordsBloc extends Cubit<UserMedicalRecordsStates>{
  final RecordRepo recordRepo;
  UserMedicalRecordsBloc({required this.recordRepo}) : super(UserMedicalRecordsInitial());
  List<MedicalRecord> records = [];


 void getUserMedicalRecords(String uid) async{
  try{
    emit(GettingUserMedicalRecords());
    List<MedicalRecord> userRecords = await recordRepo.getMedicalRecords(uid);
    records = userRecords;
    emit(GetUserMedicalRecordsSuccess(records));
  }catch(e){
    emit(GetUserMedicalRecordsError(e.toString()));
  }
 }


  addMedicalRecord(MedicalRecord record){
    records.add(record);
    emit(GetUserMedicalRecordsSuccess(records));
  }

}