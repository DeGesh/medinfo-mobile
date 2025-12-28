import 'package:degesh/data/models/booking_appointment.dart';

abstract class BookingAppointmentStates{}
class BookingAppointmentsInitial extends BookingAppointmentStates{}
class GettingAppointments extends BookingAppointmentStates{}
class GetAppointmentsError extends BookingAppointmentStates{
  final String message;
  GetAppointmentsError(this.message);
}

class GetAppointmentsSuccess extends BookingAppointmentStates{
  final List<BookingAppointment> appointments;
  GetAppointmentsSuccess(this.appointments);
}