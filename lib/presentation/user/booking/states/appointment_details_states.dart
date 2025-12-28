import 'package:degesh/data/models/booking_appointment.dart';

abstract class AppointmentDetailsStates{}
class AppointmentDetailsInitial extends AppointmentDetailsStates{}

class PendingAppointment extends AppointmentDetailsStates{
  final BookingAppointment pendingAppointment;
  PendingAppointment(this.pendingAppointment);
}


class ActiveAppointment extends AppointmentDetailsStates{
  final BookingAppointment activeAppointment;
  ActiveAppointment(this.activeAppointment);
}


class CompletedAppointment extends AppointmentDetailsStates{
  final BookingAppointment completedAppointment;
  CompletedAppointment(this.completedAppointment);
}