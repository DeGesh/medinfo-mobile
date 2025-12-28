import 'package:degesh/data/models/prescription.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/user/documents/states/user_prescription_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserPrescriptionBloc extends Cubit<UserPrescriptionStates>{
  final RecordRepo recordRepo;
  UserPrescriptionBloc({required this.recordRepo}) : super(UserPrescriptionInitial());

  List<Prescription> prescriptions = [];

  void getPrescriptions(String uid) async{
    try{
      emit(GettingUserPrescription());
      List<Prescription> userPresriptions = await recordRepo.getPrescriptions(uid);
      prescriptions = userPresriptions;
      emit(GetUserPrescriptionSuccess(prescriptions));
    }catch(e){
      emit(GetUserPrescriptionError(e.toString()));
    }
  }


  addPrescription(Prescription prescription){
    prescriptions.add(prescription);
    emit(GetUserPrescriptionSuccess(prescriptions));
  }
}