
import 'package:degesh/data/models/allergy.dart';
import 'package:degesh/data/models/blood_pressure.dart';
import 'package:degesh/data/models/booking.dart';
import 'package:degesh/data/models/booking_appointment.dart';
import 'package:degesh/data/models/medical_condition.dart';
import 'package:degesh/data/models/medical_records.dart';
import 'package:degesh/data/models/prescription.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/data/models/sugar_level.dart';
import 'package:degesh/data/models/temperature.dart';
import 'package:degesh/data/models/test_result.dart';
import 'package:degesh/data/models/treatment_plan.dart';
import 'package:degesh/data/models/user_medical_detail.dart';
import 'package:degesh/data/models/weight.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/domain/repositories/organization_repo.dart';
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:degesh/presentation/director/patients/states/director_patient_data_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DirectorPatientDataBloc extends Cubit<DirectorPatientDataStates>{
  final OrganizationRepo organizationRepo;
  final RecordRepo recordRepo;
  DirectorPatientDataBloc({required this.organizationRepo,required this.recordRepo}) : super(DirectorPatientDataInitial());
  List<BookingAppointment> patientAppointments = [];

  void getPatientBookings(String patientId,String organizationId) async{
    try{
      emit(GettingBookings());
      final List<Booking> bookings = await organizationRepo.getPatientBookings(patientId, organizationId);
      emit(GetBookingsSuccess(bookings));
    }catch(e){
      emit(GetBookingsError(e.toString()));
    }
  }




   void getPatientAppointments(String patientId,String organizationId) async{
    try{
      emit(GettingAppointments());
      final List<BookingAppointment> appointments = await organizationRepo.getPatientAppointments(patientId, organizationId);
      for(BookingAppointment appointment in appointments){
        Staff staff = await organizationRepo.getStaff(appointment.staffId);
        if(staff.organizationId == organizationId){
          patientAppointments.add(appointment);
        }
      }
      emit(GetAppointmentsSuccess(patientAppointments));
    }catch(e){
      emit(GetAppointmentsError(e.toString()));
    }
  }


   void getHealthRecords(String uid) async{
     try{
      emit(GettingHealthRecords());
    BloodPressure bloodPressure = BloodPressure(createdAt: 0, id: "", userId: "", value: 0.0);
     SugarLevel sugarLevel = SugarLevel(createdAt: 0, id: "", userId: "", value: 0.0);
      Temperature temperature = Temperature(createdAt: 0, id: "", userId: "", value: 0.0);
       Weight weight = Weight(createdAt: 0, id: "", userId: "", value: 0.0);
       UserMedicalDetail medicalDetails = UserMedicalDetail(id: "", bloodGroup: "", genotype: "", height: 0.0, userId:"");
  final List<Allergy> allergies = await recordRepo.getAllergies(uid);
    final List<MedicalCondition> conditions = await recordRepo.getMedicalConditions(uid);
     UserMedicalDetail? medicalDetailsData = await recordRepo.getUserMedicalDetails(uid);
     if(medicalDetailsData != null){
      medicalDetails = medicalDetailsData;
     }
    final List<MedicalRecord> medicalRecords = await recordRepo.getMedicalRecords(uid);
    final List<TestResult> testResults = await recordRepo.getTestResults(uid);
    final List<TreatmentPlan> treatmentPlans = await recordRepo.getTreatmentPlans(uid);
    final List<Prescription> prescriptions = await recordRepo.getPrescriptions(uid);
    Map<String,dynamic>? bloodPressureResponse = await recordRepo.getUserBloodPressure(uid);
    if(bloodPressureResponse!["status"] == true && bloodPressureResponse["blood pressures"].isNotEmpty){
     bloodPressure = bloodPressureResponse["blood pressures"][0];
    }else{
      bloodPressure = BloodPressure(createdAt: 0, id: "", userId: "", value: 0.0);
    }
    Map<String,dynamic>? sugarLevelResponse = await recordRepo.getUserSugarLevel(uid);
    if(sugarLevelResponse!["status"] == true && sugarLevelResponse["sugar levels"].isNotEmpty){
      sugarLevel = sugarLevelResponse["sugar levels"][0];
    }else{
      sugarLevel = SugarLevel(createdAt: 0, id: "", userId: "", value: 0.0);
    }

    Map<String,dynamic>? temperatureResponse = await recordRepo.getUserTemperature(uid);
    if(temperatureResponse!["status"] == true && temperatureResponse["temperatures"].isNotEmpty){
      temperature = temperatureResponse["temperatures"][0];
    }else{
      temperature = Temperature(createdAt: 0, id: "", userId: "", value: 0.0);
    }

    Map<String,dynamic>? weightResponse = await recordRepo.getUserWeight(uid);
    if(weightResponse!["status"] == true && weightResponse["weights"].isNotEmpty){
      weight = weightResponse["weights"][0];
    }else{
    weight = Weight(createdAt: 0, id: "", userId: "", value: 0.0);
    }

    emit(GetHealthRecordsSuccess(allergies,conditions, bloodPressure, sugarLevel, temperature, weight, medicalDetails!, medicalRecords, prescriptions, testResults, treatmentPlans));



     }catch(e){
      emit(GetHealthRecordsError(e.toString())) ;
          }
   

   }






}