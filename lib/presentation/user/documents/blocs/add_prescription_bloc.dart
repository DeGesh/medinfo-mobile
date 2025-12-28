import 'package:degesh/data/models/prescription.dart';
import 'package:degesh/data/models/prescription_steps.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/user/documents/states/add_prescription_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddPrescriptionBloc extends Cubit<AddPrescriptionStates>{
  final RecordRepo recordRepo;
  AddPrescriptionBloc({required this.recordRepo}) : super(AddPrescriptionInitial());


  void addPrescription(Prescription prescription,List<PrescriptionSteps> steps) async{
    try{
      emit(AddingPrescription());
      Prescription responseData = await recordRepo.addPrescription(prescription, steps);
      emit(AddPrescriptionSuccess(responseData));
    }catch(e){
      emit(AddPrescriptionError(e.toString()));
    }
  }
}