import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/presentation/director/bookings/states/booked_user_details_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookedUserDetailsBloc extends Cubit<BookedUserDetailsStates>{
  final AppUserRepo appUserRepo;
  BookedUserDetailsBloc({required this.appUserRepo}) : super(BookedUserDetailsInitial());

   void getBookedUserDetails(String userId,String staffId) async{
  
    try{
       AppUser staff = AppUser(address: "", age: 0, city: "", country: "", email: "", gender: "", image: "", name: "", phone: "", position: "", state: "", status: "", terms: false, title: "",uid: "", usertype: "", wallet: 0.0, onlineStatus: "");
      emit(GettingBookedUserDetails());
      AppUser? user = await appUserRepo.getUserById(userId);
      if(staffId != ""){
        AppUser? staffData = await appUserRepo.getUserById(staffId);
        staff = staffData!;
      }
      emit(GetBookedUserDetailsSuccess(user!,staff));
    }catch(e){
      emit(GetBookedUserDetailsError(e.toString()));
    }
  }
}