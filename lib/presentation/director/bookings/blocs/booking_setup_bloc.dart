
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/schedule.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/domain/repositories/organization_repo.dart';
import 'package:degesh/presentation/director/bookings/states/booking_setup_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookingSetupBloc extends Cubit<BookingSetupStates>{
  final OrganizationRepo organizationRepo;
  final AppUserRepo appUserRepo;
  final BookingRepo bookingRepo;
  BookingSetupBloc({required this.organizationRepo,required this.appUserRepo,required this.bookingRepo}) : super(BookingSetupInitial());

  List<Staff> staffs = [];
  List<AppUser> users = [];
  Staff selectedStaff = Staff(id: "", about: "", level: "", organizationId: "", qualification: "", rating: 0, reviews: 0, specialization:"", status: "");
  int selectedStaffUserIndex = 0;


  void getStaffs(String organizationId) async{
    try{
      emit(GettingBookingSetup());
      List<Staff> staffsData = await bookingRepo.getServiceProvidersStaffs(organizationId);
      print(staffsData.length);
       if(staffsData.isNotEmpty){
        staffs.clear();
        users.clear();
       for(Staff staff in staffsData){
       if(staff.status == "active"){
          AppUser? user = await appUserRepo.getUserById(staff.id);
          staffs.add(staff);
          users.add(user!);
        }
      }
       selectedStaff = staffs[0];
       selectedStaffUserIndex  = 0;
       }

       emit(GetBookingSetupSuccess(staffs));
    }catch(e){
      emit(GetBookingSetupError(e.toString()));
    }
  }



  selectStaff(Staff staff,int index){
    selectedStaff = staff;
    selectedStaffUserIndex = index;
  }



}