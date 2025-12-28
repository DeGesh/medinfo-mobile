import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/presentation/general/serviceproviders/states/staff_user_details_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StaffUserDetailsBloc extends Cubit<StaffUserDetailsStates>{
  final AppUserRepo appUserRepo;
  StaffUserDetailsBloc({required this.appUserRepo}) : super(StaffInitial());

  void getstaffUserDetails(String uid) async{
    try{
      emit(GettingStaffUserDetails());
      AppUser? staffUserDetails = await appUserRepo.getUserById(uid);
      emit(GetStaffUserDetailsSuccess(staffUserDetails!));
    }catch(e){
      emit(GetStaffUserDetailsError(e.toString()));
    }
  }
}