import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/booking.dart';
import 'package:degesh/data/models/education.dart';
import 'package:degesh/data/models/patients.dart';
import 'package:degesh/data/models/schedule.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/data/models/work_experience.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/domain/repositories/organization_repo.dart';
import 'package:degesh/presentation/director/staffs/states/director_staff_details_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DirectorStaffDetailsBloc extends Cubit<DirectorStaffDetailsStates>{
  final BookingRepo bookingRepo;
  final OrganizationRepo organizationRepo;
  final AppUserRepo appUserRepo;
  DirectorStaffDetailsBloc({required this.appUserRepo,required this.bookingRepo,required this.organizationRepo}): super(DirectorStaffDetailsInitial());

  List<Staff> staffs = [];
  List<Education> education = [];
  List<WorkExperience> experiences = [];
  List<Schedule> schedules = [];
  List<Booking> bookings = [];
  List<Patients> patients = [];
  AppUser staffUser = AppUser(address: "", age: 0, city: "", country: "", email: "", gender: "", image: "", name: "", phone: "", position: "", state: "", status: "", terms: false, title: "",uid: "", usertype: "", wallet: 0.0, onlineStatus: "");


  void getStaffUserDetails(String staffId) async{
     try{
      emit(GettingStaffUserDetails());
      AppUser? staffUserDetails = await appUserRepo.getUserById(staffId);
      List<Booking> staffBookings = await organizationRepo.staffBookings(staffId);
      List<Patients> staffPatients = await organizationRepo.staffPatients(staffId);
        List<Education> staffEducation = await bookingRepo.getStaffEducation(staffId);
      List<Schedule> staffSchedules = await bookingRepo.getStaffSchedules(staffId);
      List<WorkExperience> staffExperience = await bookingRepo.getStaffWorkExperience(staffId);
      education = staffEducation;
      schedules = staffSchedules;
      experiences = staffExperience;
      staffUser = staffUserDetails!;
      bookings = staffBookings;
      patients = staffPatients;
      emit(GetStaffUserDetailsSuccess(staffUser, bookings.length, patients.length,education,schedules,experiences));
      
     }catch(e){
      emit(GetStaffUserDetailsError(e.toString()));
     }
    }


    removeSchedule(int scheduleIndex){
      schedules.removeAt(scheduleIndex);
       emit(GetStaffUserDetailsSuccess(staffUser, bookings.length, patients.length,education,schedules,experiences));
    }



}