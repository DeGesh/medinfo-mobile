import 'package:degesh/data/models/allergy.dart';
import 'package:degesh/data/models/user_medical_detail.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/user/records/blocs/user_record_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserRecordBloc extends Cubit<UserRecordStates>{
  final RecordRepo recordRepo;
  UserRecordBloc({required this.recordRepo}) : super(RecordInitial());

  UserMedicalDetail _medicalDetail = UserMedicalDetail(id: "", bloodGroup: "", genotype: "", height: 0.0, userId: "");
  UserMedicalDetail get medicalDetails => _medicalDetail;



  void getConsentList(String uid) async{
    try{
      emit(GettingConsent());
      List consentList = await recordRepo.getConsenstList(uid);
      emit(GettingConsentSuccess(consentList));
    }catch(e){
      emit(GettingConsentError(e.toString()));
    }
  }



  void addAllergy(Allergy allergy,String uid) async{
    try{
      emit(AddingAllergy());
      String responseMessage = await recordRepo.saveAllergy(allergy, uid);
      if(responseMessage == "allergy added successfully"){
        emit(AddingAllergySuccess());
      }else{
        emit(AddingAllergyError(responseMessage));
      }
    }catch(e){
      emit(AddingAllergyError(e.toString()));
    }  
    }


    


    void getMedicalDetails(String uid) async{
        try{
          emit(GettingMedicalDetails());
        UserMedicalDetail? details = await recordRepo.getUserMedicalDetails(uid);
        if(details != null){
         _medicalDetail = details;
        emit(GettingMedicalDetailsSuccess(medicalDetails));
        }else{
        emit(GettingMedicalDetailsSuccess(_medicalDetail));
        }
        }catch(e){
          emit(GettingMedicalDetailsError(e.toString()));
        }
    }


     void updateMedicalDetails(UserMedicalDetail details){
      _medicalDetail = details;
     }


   





}