import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/domain/repositories/organization_repo.dart';
import 'package:degesh/presentation/director/patients/states/director_patient_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DirectorPatientBloc extends Cubit<DirectorPatientStates>{
  final OrganizationRepo organizationRepo;
  final AppUserRepo appUserRepo;
  final BookingRepo bookingRepo;
  DirectorPatientBloc({required this.appUserRepo,required this.bookingRepo,required this.organizationRepo}) : super(DirectorPatientInitial());
  
  void getPatientDetails(String userId) async{
    try{
      emit(GettingPatientDetails());
      final AppUser? userDetails = await appUserRepo.getUserById(userId);
      emit(GetPatientSuccess(userDetails!));
    }catch(e){
      emit(GetPatientError(e.toString()));
    }
  }
  
}