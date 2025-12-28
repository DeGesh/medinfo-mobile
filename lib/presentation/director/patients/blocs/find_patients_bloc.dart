import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/domain/repositories/organization_repo.dart';
import 'package:degesh/presentation/director/patients/states/find_patients_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FindPatientsBloc extends Cubit<FindPatientsStates>{
  final AppUserRepo appUserRepo;
  final OrganizationRepo organizationRepo;
  FindPatientsBloc({required this.appUserRepo,required this.organizationRepo}) : super(FindPatientsInitial());
  List<AppUser> users = [];
  List<String> countries = [];
  String country = "";


  void getUsers(String organizationId) async{
     try{
      emit(GettingUsers());
      List<AppUser> appUsers = await appUserRepo.getUsers();
      for(AppUser user in appUsers){
        bool checkPatient = await organizationRepo.checkPatient(organizationId, user.uid);
        if(checkPatient == false){
          users.add(user);
          if(!countries.contains(user.country)){
            countries.add(user.country);
          }
        }
        country = countries[0];
      }

      emit(GetUsersSuccess(users,countries,country));
     }catch(e){
      emit(GetUsersError(e.toString()));
     }
  }



  setCountry(String country){
    country = country;
  }


  searchUsersByCountry(String searchTerm) async{
    if(searchTerm.isEmpty){
      emit(GetUsersSuccess(users, countries, country));
    }else{
       List<AppUser>  result = users.where((user) => user.country  == country).toList();
       emit(SearchUsers(result, countries, country));
    }
  }
  


}