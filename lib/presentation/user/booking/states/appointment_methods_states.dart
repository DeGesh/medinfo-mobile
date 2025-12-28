import 'package:degesh/data/models/booking_appointment.dart';

abstract class AppointmentMethodsStates{}
class AppointmentMetodsInitial extends AppointmentMethodsStates{}
class ActivatingAppointment extends AppointmentMethodsStates{}
class ActivateAppointmentError extends AppointmentMethodsStates{
  final String message;
  ActivateAppointmentError(this.message);
}

class ActivateAppointmentSuccess extends AppointmentMethodsStates{
  final BookingAppointment appointment;
  ActivateAppointmentSuccess(this.appointment);
}


class SavingRecommendation extends AppointmentMethodsStates{}
class SaveRecommendationError extends AppointmentMethodsStates{
  final String message;
  SaveRecommendationError(this.message);
}
class SaveRecommendationSuccess extends AppointmentMethodsStates{
  final BookingAppointment appointment;
  SaveRecommendationSuccess(this.appointment);
}


class SavingPrescrition extends AppointmentMethodsStates{}
class SavePrescriptionError extends AppointmentMethodsStates{
  final String message;
  SavePrescriptionError(this.message);
}

class SavePrescriptionSuccess extends AppointmentMethodsStates{
  final BookingAppointment appointment;
  SavePrescriptionSuccess(this.appointment);
}


class SavingSignature extends AppointmentMethodsStates{}
class SaveSignatureError extends AppointmentMethodsStates{
  final String message;
  SaveSignatureError(this.message);
}

class SaveSignatureSuccess extends AppointmentMethodsStates{
  final BookingAppointment appointment;
  SaveSignatureSuccess(this.appointment);
}





