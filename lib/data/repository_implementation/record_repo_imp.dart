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
import 'package:degesh/domain/repositories/record_repo.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';

class RecordRepoImp implements RecordRepo{
  CollectionReference bookingCollection = FirebaseFirestore.instance.collection("bookings");
  CollectionReference consentCollection = FirebaseFirestore.instance.collection("consents");
  CollectionReference allergyCollection = FirebaseFirestore.instance.collection("allergies");
  CollectionReference medicalDetailsCollection = FirebaseFirestore.instance.collection("user_medical_details");
  CollectionReference weightCollection = FirebaseFirestore.instance.collection("weight");
  CollectionReference temperatureCollection = FirebaseFirestore.instance.collection("temperature");
  CollectionReference sugarLevelCollection = FirebaseFirestore.instance.collection("sugar_level");
  CollectionReference bloodPressureCollection = FirebaseFirestore.instance.collection("blood_pressure");
  CollectionReference medicalConditionCollection = FirebaseFirestore.instance.collection("medical_conditions");
  CollectionReference medicalRecordsCollection = FirebaseFirestore.instance.collection("medical_records");
  CollectionReference testResultCollection = FirebaseFirestore.instance.collection("test_results");
  CollectionReference treatmentPlanCollection = FirebaseFirestore.instance.collection("treatment_plans");
  CollectionReference treatmentPlanStepsCollection = FirebaseFirestore.instance.collection("treatment_plan_steps");
  CollectionReference prescriptionCollection = FirebaseFirestore.instance.collection("prescriptions");
  CollectionReference prescriptionStepsCollection = FirebaseFirestore.instance.collection("prescription_steps");



  @override
  Future<List> getConsenstList(String uid) async{
   try{
      List result = [];
    var bookings = await bookingCollection.where("user_id",isEqualTo:uid).get();
    if(bookings.size > 0){
        for(var i = 0; i < bookings.docs.length;i++){
          var consentDetails = await consentCollection.where("user_id",isEqualTo:uid).where("staff_id",isEqualTo: bookings.docs[i]["staff_id"]).get();
          if(consentDetails.size > 0){
            var staff = {
              "staff_id" : bookings.docs[i]["staff_id"],
              "is_allowed" : true,
              "consent_id" : consentDetails.docs[0]["consent_id"],
              "organization_id" : consentDetails.docs[0]["organization_id"]
            };
            
              result.add(staff);
         
          }else{
                var staff = {
              
              "staff_id" : bookings.docs[i]["staff_id"],
              "is_allowed" : false,
              "organization_id" : bookings.docs[i]["organization_id"]
            };

          
              result.add(staff);
           
          }
          
        }
       
    }
   return result;

   }catch(e){
    throw Exception(e.toString());
   }
  }


  @override
  Future<List<Allergy>> getAllergies(String uid) async{
    try{
      final allergySnapshots = await allergyCollection.where("user_id",isEqualTo: uid).get();
      final List<Allergy> allergies = allergySnapshots.docs.map((doc) => Allergy.fromJson(doc.data() as Map<String,dynamic>)).toList();
      return allergies;
    }catch(e){
      throw Exception(e.toString());
    }
  }



  @override
  Future<String> saveAllergy(Allergy allergy,String uid) async{
    String responseMessage;
    try{
var checkAllergy = await allergyCollection.where("user_id",isEqualTo:uid).where("allergy",isEqualTo: allergy.allergy.toLowerCase()).get();
                          if(checkAllergy.size > 0){
                           responseMessage = "you have already added this allergy";
                          }else{
                            await FirebaseFirestore.instance.collection("allergies").doc(allergy.id).set(
                            allergy.toJson()
                          );
                   responseMessage = "allergy added successfully";
       }

return responseMessage;
    }catch(e){
      throw Exception(e.toString());
    }


  }

  @override
   Future<UserMedicalDetail>saveUserMedicalDetail(UserMedicalDetail detail,String uid) async{
    try{
      await medicalDetailsCollection.doc(detail.id).set(detail.toJson());
      final addedMedicalDetails = await medicalDetailsCollection.doc(detail.id).get();
      final UserMedicalDetail medicalDetail = UserMedicalDetail.fromJson(addedMedicalDetails.data() as Map<String,dynamic>);
      return medicalDetail;
    }catch(e){
      throw Exception(e.toString());
    }
   }

   @override
  Future<UserMedicalDetail?> getUserMedicalDetails(String uid) async{
    try{
       final medicalDetailsSnapshot = await medicalDetailsCollection.where("user_id",isEqualTo: uid).get();
    if(medicalDetailsSnapshot.size == 0){
      return null;
    }else{
      final UserMedicalDetail medicalDetail = UserMedicalDetail.fromJson(medicalDetailsSnapshot.docs[0].data() as Map<String,dynamic>);
      return medicalDetail;
    }
    }catch(e){
      throw Exception(e.toString());
    }
      }

  @override
  Future<UserMedicalDetail> updateUserMedicalDetails(String value,String updateValue,String id) async{
    try{
    if(value == "height"){
        await medicalDetailsCollection.doc(id).update({
        value : double.parse(updateValue)
      });
    }else{
        await medicalDetailsCollection.doc(id).update({
        value : updateValue
      });
    }

    final userMedicalDetail = await medicalDetailsCollection.doc(id).get();
    final UserMedicalDetail medicalDetail = UserMedicalDetail.fromJson(userMedicalDetail.data() as Map<String,dynamic>);
    return medicalDetail;

    }catch(e){
      throw Exception(e.toString());
    }
   
  }


  @override
  Future<Map<String,dynamic>?> getUserWeight(String uid)  async{
    try{
      final weightSnapshots = await weightCollection.where("userId",isEqualTo:uid).orderBy("createdAt",descending:false).limit(10).get();
      if(weightSnapshots.size  == 0){
        return {"status" : false, "message" : "no weight record"};
      }else{
     final medicalDetailsSnapshot = await medicalDetailsCollection.where("user_id",isEqualTo: uid).get();
     final List<Weight> weights = weightSnapshots.docs.map((doc) => Weight.fromJson(doc.data() as Map<String,dynamic>)).toList();
    if(medicalDetailsSnapshot.size == 0){
      return {"status": true,"weights" : weights,"height" : 0};
     }else{
        return {"status": true,"weights" : weights,"height" : medicalDetailsSnapshot.docs[0]["height"]};
     }

      }
      
    }catch(e){
     throw Exception(e.toString());
    }
  }



  @override
  Future<Weight> saveNewWeight(Weight weight)  async{
   try{
    await weightCollection.doc(weight.id).set(weight.toJson());
    return weight;
   }catch(e){
    throw Exception(e.toString());
   }
  }


  @override
  Future<String> deleteWeight(Weight weight) async{
    try{
      await weightCollection.doc(weight.id).delete();
      return "weight deleted successfully";
    }catch(e){
      throw Exception(e.toString());
    }
  }


  @override
  Future<Map<String, dynamic>?> getUserBloodPressure(String uid) async{
   try{
    final bloodPressureSnapshot = await bloodPressureCollection.where("userId",isEqualTo: uid).orderBy("createdAt",descending: false).limit(10).get();
    if(bloodPressureSnapshot.size == 0){
      return {"status" : false,"message" : "no blood pressure data"};
    }else{
      final List<BloodPressure> bloodPressureList = bloodPressureSnapshot.docs.map((doc) => BloodPressure.fromJson(doc.data() as Map<String,dynamic>)).toList();
      return {"status" : true, "blood pressures" : bloodPressureList};
    }
   }catch(e){
    throw Exception(e.toString());
   }
  }

@override
  Future<BloodPressure> saveNewBloodPressure(BloodPressure bloodPressure) async{
    try{
      await bloodPressureCollection.doc(bloodPressure.id).set(bloodPressure.toJson());
      return bloodPressure;
    }catch(e){
      throw Exception(e.toString());
    }
  }


  @override
  Future<String> deleteBloodPressure(BloodPressure bloodPressure) async{
     try{
      await bloodPressureCollection.doc(bloodPressure.id).delete();
      return "blood pressure deleted successfully";
     }catch(e){
      throw Exception(e.toString());
     }
  }



  @override
  Future<Map<String, dynamic>?> getUserSugarLevel(String uid) async{
   try{
    final  sugarLevelSnapshots = await sugarLevelCollection.where("userId",isEqualTo: uid).orderBy("createdAt",descending: false).limit(10).get();
    if(sugarLevelSnapshots.size == 0){
      return {"status" : false,"message" : "no sugar level data"};
    }else{
      final List<SugarLevel> sugarLevels = sugarLevelSnapshots.docs.map((doc) => SugarLevel.fromJson(doc.data() as Map<String,dynamic>)).toList();
      return {"status" : true,"sugar levels" : sugarLevels};
    }
   }catch(e){
    throw Exception(e.toString());
   }
  }


  @override
  Future<SugarLevel> saveNewSugarLevel(SugarLevel sugarLevel) async{
   try{
    await sugarLevelCollection.doc(sugarLevel.id).set(sugarLevel.toJson());
    return sugarLevel;
   }catch(e){
    throw Exception(e.toString());
   }
  }

  @override
  Future<String> deleteSugarLevel(SugarLevel sugarLevel) async{
    try{
      await sugarLevelCollection.doc(sugarLevel.id).delete();
      return "sugar level deleted successfully";
    }catch(e){
      throw Exception(e.toString());
    }
  }


  @override
  Future<Map<String, dynamic>?> getUserTemperature(String uid) async{
    try{
      final temperatureSnapshots = await temperatureCollection.where("userId",isEqualTo: uid).orderBy("createdAt",descending: false).limit(10).get();
      if(temperatureSnapshots.size == 0){
        return {"status" : false,"message" : "no temperature data"};
      }else{
        final List<Temperature> temperatures = temperatureSnapshots.docs.map((doc) => Temperature.fromJson(doc.data() as Map<String,dynamic>)).toList();
        return {"status" : true,"temperatures" : temperatures};
      }
    }catch(e){
      throw Exception(e.toString());
    }
  }


  @override
  Future<Temperature> saveNewTemperature(Temperature temperature) async{
     try{
       await temperatureCollection.doc(temperature.id).set(temperature.toJson());
       return temperature;
     }catch(e){
      throw Exception(e.toString());
     }
  }


  @override
  Future<String> DeleteTemperature(Temperature temperature) async{
    try{
     await temperatureCollection.doc(temperature.id).delete();
     return "temperature deleted successfully";
    }catch(e){
      throw Exception(e.toString());
    }
  }


  @override
  Future<List<MedicalCondition>> getMedicalConditions(String uid) async{
   try{
       final conditionSnapshot = await medicalConditionCollection.where("user_id",isEqualTo: uid).get();
       final List<MedicalCondition> medicalConditions = conditionSnapshot.docs.map((doc) => MedicalCondition.fromJson(doc.data() as Map<String,dynamic>)).toList();
       return medicalConditions;
   }catch(e){
    throw Exception(e.toString());
   }
  }


  @override
  Future<MedicalCondition> addMedicalCondition(MedicalCondition medicalCondition) async{
    try{
      await medicalConditionCollection.doc(medicalCondition.id).set(medicalCondition.toJson());
      return medicalCondition;
    }catch(e){
      throw Exception(e.toString());
    }
  }

  @override
  Future<String> deleteMedicalCondition(MedicalCondition condition) async{
    try{
      await medicalConditionCollection.doc(condition.id).delete();
      return "medical condition deleted successfully";
    }catch(e){
      throw Exception(e.toString());
    }
  }





  @override
  Future<List<MedicalRecord>> getMedicalRecords(String uid) async{
   try{
    final recordsSnapshots = await medicalRecordsCollection.where("user_id",isEqualTo: uid).get();
   final List<MedicalRecord> medicalRecords = recordsSnapshots.docs.map((doc) => MedicalRecord.fromJson(doc.data() as Map<String,dynamic>)).toList();
   return medicalRecords;
   }catch(e){
    throw Exception(e.toString());
   }
  }


  @override
  Future<MedicalRecord> addMedicalRecord(MedicalRecord record) async{
    try{
      await medicalRecordsCollection.doc(record.id).set(record.toJson());
      return record;
    }catch(e){
      throw Exception(e.toString());
    }
  }




  @override
  Future<List<TestResult>> getTestResults(String uid) async{
   try{
    final testResultSnapshots = await testResultCollection.where("user_id",isEqualTo: uid).get();
    final List<TestResult> testResults = testResultSnapshots.docs.map((doc) =>TestResult.fromJson(doc.data() as Map<String,dynamic>)).toList();
    return testResults;

   }catch(e){
    throw Exception(e.toString());
   }
  }


  @override
  Future<TestResult> addTestResult(TestResult data) async{
    try{
      await testResultCollection.doc(data.id).set(data.toJson());
      return data;
    }catch(e){
      throw Exception(e.toString());
    }
  }


  @override
  Future<List<TreatmentPlan>> getTreatmentPlans(String uid) async{
     try{
      final treatmentPlansSnapshot = await treatmentPlanCollection.where("user_id",isEqualTo: uid).get();
      final List<TreatmentPlan> treatmentPlans = treatmentPlansSnapshot.docs.map((doc) => TreatmentPlan.fromJson(doc.data() as Map<String,dynamic>)).toList();
      return treatmentPlans;
     }catch(e){
      throw Exception(e.toString());
     }
  }



  @override
  Future<TreatmentPlan> addTreatmentPlan(TreatmentPlan treatmentPlan, List<TreatmentPlanStep> steps) async{
    try{
      await treatmentPlanCollection.doc(treatmentPlan.id).set(treatmentPlan.toJson());
      for(TreatmentPlanStep plan in steps){
        await treatmentPlanStepsCollection.doc(plan.id).set(plan.toJson());
      }
      return treatmentPlan;
    }catch(e){
      throw Exception(e.toString());
    }
  }


  @override
  Future<List<Prescription>> getPrescriptions(String uid) async{
   try{
    final prescriptionSnapshots = await prescriptionCollection.where("user_id",isEqualTo: uid).get();
    List<Prescription> prescriptions = prescriptionSnapshots.docs.map((doc) => Prescription.fromJson(doc.data() as Map<String,dynamic>)).toList();
    return prescriptions;
   }catch(e){
    throw Exception(e.toString());
   }
  }


  @override
  Future<Prescription> addPrescription(Prescription prescription, List<PrescriptionSteps> steps) async{
   try{
    await prescriptionCollection.doc(prescription.id).set(prescription.toJson());
    for(PrescriptionSteps step in steps){
      await prescriptionStepsCollection.doc(step.id).set(step.toJson());
    }
    return prescription;
   }catch(e){
    throw Exception(e.toString());
   }
  }


  


}