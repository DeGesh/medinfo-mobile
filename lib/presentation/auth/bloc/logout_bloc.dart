import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/presentation/auth/bloc/logout_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LogoutBloc extends Cubit<LogoutStates>{
  final AppUserRepo appUserRepo;
  LogoutBloc({required this.appUserRepo}) : super(LogoutInitial());


  void logout() async{
    try{
      emit(LoggingOut());
      String? responseData = await appUserRepo.signout();
      if(responseData == "signout successful"){
        emit(LogoutSuccess("signout successful"));
      }
    }catch(e){
      emit(LogoutError(e.toString()));
    }
  }
}