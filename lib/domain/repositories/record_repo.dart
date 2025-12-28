import 'package:degesh/data/models/allergy.dart';
import 'package:degesh/data/models/blood_pressure.dart';
import 'package:degesh/data/models/medical_condition.dart';
import 'package:degesh/data/models/medical_records.dart';
import 'package:degesh/data/models/prescription.dart';
import 'package:degesh/data/models/prescription_steps.dart';
import 'package:degesh/data/models/sugar_level.dart';
import 'package:degesh/data/models/temperature.dart';
import 'package:degesh/data/models/test_result.dart';
import 'package:degesh/data/models/treatment_plan.dart';
import 'package:degesh/data/models/treatment_plan_step.dart';
import 'package:degesh/data/models/user_medical_detail.dart';
import 'package:degesh/data/models/weight.dart';

abstract class RecordRepo{
  Future<List> getConsenstList(String uid);
  Future<List<Allergy>> getAllergies(String uid);
  Future<String> saveAllergy(Allergy allergy,String uid);
  Future<UserMedicalDetail>saveUserMedicalDetail(UserMedicalDetail detail,String uid);
  Future<UserMedicalDetail?> getUserMedicalDetails(String uid);
  Future<UserMedicalDetail> updateUserMedicalDetails(String value,String updateValue,String id);
  Future<Map<String,dynamic>?> getUserWeight(String uid);
  Future<Weight> saveNewWeight(Weight weight);
  Future<String> deleteWeight(Weight weight);


 Future<Map<String,dynamic>?> getUserTemperature(String uid);
  Future<Temperature> saveNewTemperature(Temperature temperature);
  Future<String> DeleteTemperature(Temperature temperature);
    Future<Map<String,dynamic>?> getUserBloodPressure(String uid);
  Future<BloodPressure> saveNewBloodPressure(BloodPressure bloodPressure);
  Future<String> deleteBloodPressure(BloodPressure bloodPressure);
    Future<Map<String,dynamic>?> getUserSugarLevel(String uid);
  Future<SugarLevel> saveNewSugarLevel(SugarLevel sugarLevel);
  Future<String> deleteSugarLevel(SugarLevel sugarLevel);
  Future<List<MedicalCondition>> getMedicalConditions(String uid);
  Future<MedicalCondition> addMedicalCondition(MedicalCondition medicalCondition);
  Future<String> deleteMedicalCondition(MedicalCondition condition);
  Future<List<MedicalRecord>> getMedicalRecords(String uid);
  Future<MedicalRecord> addMedicalRecord(MedicalRecord record);
  Future<List<TestResult>> getTestResults(String uid);
  Future<TestResult> addTestResult(TestResult data);
  Future<List<TreatmentPlan>> getTreatmentPlans(String uid);
  Future<TreatmentPlan> addTreatmentPlan(TreatmentPlan treatmentPlan,List<TreatmentPlanStep> steps);
  Future<List<Prescription>> getPrescriptions(String uid);
  Future<Prescription> addPrescription(Prescription prescription, List<PrescriptionSteps> steps);
  

}