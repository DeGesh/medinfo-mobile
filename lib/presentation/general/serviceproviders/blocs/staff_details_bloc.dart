import 'package:degesh/data/models/education.dart';
import 'package:degesh/data/models/schedule.dart';
import 'package:degesh/data/models/work_experience.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/presentation/general/serviceproviders/states/staff_details_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StaffDetailsBloc extends Cubit<StaffDetailsStates>{
  final BookingRepo bookingRepo;
  StaffDetailsBloc({required this.bookingRepo}) : super(StaffDetailsInitial());


  void getStaffDetails(String staffId) async{
    try{
      emit(GettingStaffDetails());
      List<Education> staffEducation = await bookingRepo.getStaffEducation(staffId);
      List<Schedule> staffSchedules = await bookingRepo.getStaffSchedules(staffId);
      List<WorkExperience> staffExperience = await bookingRepo.getStaffWorkExperience(staffId);
      emit(GetStaffDetailsSuccess(staffEducation, staffSchedules, staffExperience));
    }catch(e){
      emit(GetStaffDetailsError(e.toString()));
    }
  }
}