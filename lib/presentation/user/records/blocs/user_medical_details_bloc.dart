import 'package:degesh/data/models/user_medical_detail.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/user/records/blocs/user_medical_details_states.dart';
import 'package:degesh/presentation/user/records/blocs/user_record_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserMedicalDetailsBloc extends Cubit<UserMedicalDetailsStates>{
  final RecordRepo recordRepo;
  UserMedicalDetailsBloc({required this.recordRepo}) : super(UserMedicalDetailsInitial());


  
   


    void saveMedicalDetails(UserMedicalDetail medicalDetail,String uid) async{
      try{
        emit(SavingMedicalDetails());
        UserMedicalDetail details = await recordRepo.saveUserMedicalDetail(medicalDetail, uid);
        final UserRecordBloc recordBloc = UserRecordBloc(recordRepo: recordRepo);
         recordBloc.updateMedicalDetails(details);
        emit(SavaingMedicalDetailsSuccess());
      }catch(e){
        emit(SavingMedicalDetailsError(e.toString()));
      }
    }


    void updateMedicalDetatils(String value,String updateValue,id) async{
       try{
        emit(UpdatingMedicalDetail());
        UserMedicalDetail details = await recordRepo.updateUserMedicalDetails(value, updateValue,id);
        final UserRecordBloc recordBloc = UserRecordBloc(recordRepo: recordRepo);
         recordBloc.updateMedicalDetails(details);
        emit(UpdatingMedicalDetailsSuccess());
       }catch(e){
        emit(UpdatingMedicalDetailError(e.toString()));
       }
    }

}