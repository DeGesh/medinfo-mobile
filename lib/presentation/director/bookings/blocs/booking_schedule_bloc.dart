import 'package:degesh/data/models/schedule.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/presentation/director/bookings/states/booking_schedule_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookingScheduleBloc extends Cubit<BookingScheduleStates>{
  final BookingRepo bookingRepo;
  BookingScheduleBloc({required this.bookingRepo}) : super(BookingScheduleInitial());

  List<Schedule> schedules = [];
  Schedule selectedSchedule = Schedule(id: "", day: "", staffId: "", timeFrom: "", timeTo: "");

  void getSchedules(String staffId) async{
    try{
      emit(GettingSchedules());
      List<Schedule> schedulesData = await bookingRepo.getStaffSchedules(staffId);
      schedules = schedulesData;
      selectedSchedule = schedulesData[0];
      emit(GetSchedulesSuccess(schedules));
    }catch(e){
      emit(GetSchedulesError(e.toString()));
    }
  }



  selectSchedule(Schedule schedule){
    selectedSchedule = schedule;
  }





}