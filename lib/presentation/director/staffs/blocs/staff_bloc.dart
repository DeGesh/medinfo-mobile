import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/domain/repositories/organization_repo.dart';
import 'package:degesh/presentation/director/staffs/states/staff_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StaffBloc extends Cubit<StaffStates>{
  final BookingRepo bookingRepo;
  final OrganizationRepo organizationRepo;
  final AppUserRepo appUserRepo;
  StaffBloc({required this.bookingRepo,required this.organizationRepo,required this.appUserRepo}) : super(StaffIniitial());
  List<Staff> staffs = [];
  List<AppUser> users = [];

  void getStaffs(String organizationId) async{
    try{
      emit(GettingStaffs());
      List<Staff> staffsData = await bookingRepo.getServiceProvidersStaffs(organizationId);
       if(staffsData.isNotEmpty){
         for(Staff staff in staffsData){
          AppUser? user = await appUserRepo.getUserById(staff.id);
          if(user != null){
            users.add(user);
          }
         }
       }
      staffs = staffsData;
      emit(GetStaffSuccess(staffs));
    }catch(e){
      emit(GetStaffError(e.toString()));
    }
  }



    



}