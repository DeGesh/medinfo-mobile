import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/auth/bloc/login_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginBloc extends Cubit<LoginStates>{
  AppUserRepo appUserRepo;
  LoginBloc({required this.appUserRepo}) : super(PageInitial());


  loginUser(String phone,String password) async{
     try{
       emit(LoggingUser());
      Map<String,dynamic>? responseData = await appUserRepo.loginUser(phone, password);
      if(responseData!["status"] == true){
        emit(LoggingUserSuccess(
          responseData["user"]
        ));
      }else{
        emit(LoggingUserError(
           responseData["message"]
        ));
      }
     }catch(e){
       emit(LoggingUserError(e.toString()));
     }  
     } 
}