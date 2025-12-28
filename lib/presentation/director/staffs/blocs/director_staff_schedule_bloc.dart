
import 'package:degesh/data/models/schedule.dart';
import 'package:degesh/domain/repositories/organization_repo.dart';
import 'package:degesh/presentation/director/staffs/states/director_staff_schedule_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DirectorStaffScheduleBloc extends Cubit<DirectorStaffScheduleStates>{
  final OrganizationRepo organizationRepo;
  DirectorStaffScheduleBloc({required this.organizationRepo}) : super(DirectorStaffScheduleInitial());
  

  void deleteSchedule(Schedule schedule,int scheduleIndex) async{
    try{
      emit(DeletingStaffSchedule());
      String responseMessage = await organizationRepo.deleteStaffSchedule(schedule);
      if(responseMessage == "schedule deleted successfully"){
        emit(DeleteStaffScheduleSuccess(scheduleIndex));
      }else{
        emit(DeleteStaffScheduleError("schedule could not be deleted"));
      }
    }catch(e){
      emit(DeleteStaffScheduleError(e.toString()));
    }
  }
}