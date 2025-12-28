import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/patients.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/domain/repositories/organization_repo.dart';
import 'package:degesh/presentation/director/patients/states/director_patients_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DirectorPatientsBloc extends Cubit<DirectorPatientsStates>{
  final OrganizationRepo organizationRepo;
  final AppUserRepo appUserRepo;
  DirectorPatientsBloc({required this.organizationRepo,required this.appUserRepo}) : super(DirectorPatientsInitial());

  List<Patients> patients = [];
  List<AppUser> users = [];

  void getPatients(String organizationId) async{
    try{
      emit(GettingPatients());
      List<Patients> patientsData  = await organizationRepo.getPatients(organizationId);
      if(patientsData.isNotEmpty){
        for(Patients patient in patientsData){
          AppUser? user = await appUserRepo.getUserById(patient.userId);
          if(user != null){
             users.add(user);
          }
         
        }
      }
      patients = patientsData;
      emit(GetPatientsSuccess(patients));
    }catch(e){
      emit(GetPatientsError(e.toString()));
    }
  }


  displayPatientsByCity(String city){
   if(city.isEmpty){
    emit(GetPatientsSuccess(patients));
   }else{
     List<Patients>  result = patients.where((patient) => patient.city.toLowerCase()  == city.toLowerCase()).toList();
    emit(SearchPatients(result));
   }
  }

  displayPatientsByName(String name){
    if(name.isEmpty){
      emit(GetPatientsSuccess(patients));
    }else{
        List<Patients>   result = patients.where((patient) => patient.name.toLowerCase()  == name.toLowerCase()).toList();
        emit(SearchPatients(result));
    }
  }




}