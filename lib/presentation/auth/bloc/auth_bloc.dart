
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/presentation/auth/bloc/auth_states.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthBloc extends Cubit<AuthStates>{
  AppUserRepo authRepo;
  AuthBloc({required this.authRepo}) : super(AuthInitial());

  AppUser _appUser = AppUser(address: "", age: 0, city: "", country: "", email: "", gender: "", image: "", name: "", phone: "", position: "", state: "", status: "", terms: false, title: "",uid: "", usertype: "", wallet: 0.0, onlineStatus: "");
  AppUser get appUser => _appUser;


  void checkAuth() async{
    try{
      emit(AuthInitial());
       var responseMessage = await authRepo.getLoggedUser();
       if(responseMessage == "no logged user"){
        emit(UnAuthenticated());
       }else{
        FirebaseAuth firebaseAuth = FirebaseAuth.instance;
        AppUser? loggedUser =  await authRepo.getUserById(firebaseAuth.currentUser!.uid);
        if(loggedUser != null){
          _appUser = loggedUser;
          emit(Authenticated(
          loggedUser
          ));
        }else{
          emit(UnAuthenticated());
        }
       }
    }catch(e){
      emit(UnAuthenticated());
    }
  }


   updateAuth(AppUser user){
    _appUser = user;
   }




   


}