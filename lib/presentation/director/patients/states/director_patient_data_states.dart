import 'package:degesh/data/models/allergy.dart';
import 'package:degesh/data/models/blood_pressure.dart';
import 'package:degesh/data/models/booking.dart';
import 'package:degesh/data/models/booking_appointment.dart';
import 'package:degesh/data/models/medical_condition.dart';
import 'package:degesh/data/models/medical_records.dart';
import 'package:degesh/data/models/prescription.dart';
import 'package:degesh/data/models/sugar_level.dart';
import 'package:degesh/data/models/temperature.dart';
import 'package:degesh/data/models/test_result.dart';
import 'package:degesh/data/models/treatment_plan.dart';
import 'package:degesh/data/models/user_medical_detail.dart';
import 'package:degesh/data/models/weight.dart';
import 'package:degesh/presentation/user/records/pages/user_medical_details.dart';

abstract class DirectorPatientDataStates{}
class DirectorPatientDataInitial extends DirectorPatientDataStates{}
class GettingBookings extends DirectorPatientDataStates{}
class GetBookingsError extends DirectorPatientDataStates{
  final String message;
  GetBookingsError(this.message);
}

class GetBookingsSuccess extends DirectorPatientDataStates{
  final List<Booking> bookings;
  GetBookingsSuccess(this.bookings);
}


class GettingAppointments extends DirectorPatientDataStates{}
class GetAppointmentsError extends DirectorPatientDataStates{
  final String message;
  GetAppointmentsError(this.message);
}

class GetAppointmentsSuccess extends DirectorPatientDataStates{
  final List<BookingAppointment> appointments;
  GetAppointmentsSuccess(this.appointments);
}


class GettingHealthRecords extends DirectorPatientDataStates{}
class GetHealthRecordsError extends DirectorPatientDataStates{
  final String message;
  GetHealthRecordsError(this.message);
}

class GetHealthRecordsSuccess extends DirectorPatientDataInitial{
  final List<Allergy> allergies;
  final List<MedicalCondition> conditions;
  final UserMedicalDetail medicalDetails;
  final List<MedicalRecord> medicalRecords;
  final List<TestResult> testResults;
  final List<TreatmentPlan> treatmentPlans;
  final List<Prescription> prescriptions;
  final BloodPressure lastBloodPressure;
  final SugarLevel lastSugarLevel;
  final Temperature lastTemperature;
  final Weight lastWeight;

  GetHealthRecordsSuccess(this.allergies,this.conditions,this.lastBloodPressure,this.lastSugarLevel,this.lastTemperature,
  this.lastWeight,this.medicalDetails,this.medicalRecords,this.prescriptions,this.testResults,this.treatmentPlans);

}