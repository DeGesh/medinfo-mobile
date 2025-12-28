import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/booking.dart';
import 'package:degesh/data/models/booking_appointment.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/data/models/organization_transaction.dart';
import 'package:degesh/data/models/patients.dart';
import 'package:degesh/data/models/schedule.dart';
import 'package:degesh/data/models/service.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/data/models/staff_salary.dart';
import 'package:degesh/domain/repositories/organization_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

class OrganizationRepoImp implements OrganizationRepo{

    CollectionReference organizationCollection = FirebaseFirestore.instance.collection("organizations");
    CollectionReference servicesCollection = FirebaseFirestore.instance.collection("services");
    CollectionReference staffsCollection = FirebaseFirestore.instance.collection("staffs");
    CollectionReference salaryCollection = FirebaseFirestore.instance.collection("staff_salaries");
     CollectionReference userCollection = FirebaseFirestore.instance.collection("users");
     CollectionReference bookingsCollection = FirebaseFirestore.instance.collection("bookings");
     CollectionReference patientsCollection = FirebaseFirestore.instance.collection("patients");
     CollectionReference scheduleCollection = FirebaseFirestore.instance.collection("schedules");
     CollectionReference appointmentCollection = FirebaseFirestore.instance.collection("booking_appointments");
     CollectionReference transactionCollection = FirebaseFirestore.instance.collection("organization_transactions");
 

  @override
  Future<Organization> createOrganization(Organization organization) async{
    try{
      await organizationCollection.doc(organization.id).set(organization.toJson());
      return organization;
    }catch(e){
      throw Exception(e.toString());
    }
  }


  @override
  Future<Organization> updateOrganization(Map<String, dynamic> data,String? newLogo,String organizationId) async{
   try{
     if(newLogo != null){
      await organizationCollection.doc(organizationId).update({
        "logo" : newLogo
      });
     }

      if(data["country"] != "" && data["state"] != "" && data["city"] != ""){
        await organizationCollection.doc(organizationId).update({
          "country" : data["country"],
          "state" : data["state"],
          "city" : data["city"]
        });
      }

      if(data["address"] != ""){
        await organizationCollection.doc(organizationId).update({
          "address" : data["address"]
        });
      }

      if(data["staffSize"] != ""){
        await organizationCollection.doc(organizationId).update({
          "staff_size" : int.parse(data["staffSize"])
        });
      }

      final organizationSnapshot = await organizationCollection.doc(organizationId).get();
      final Organization organization = Organization.fromJson(organizationSnapshot.data() as Map<String,dynamic>);
      return organization;

     
   }catch(e){
    throw Exception(e.toString());
   }
  }


    @override
  Future<Organization> updateLicense(Map<String, dynamic> data) async{
    try{
      await organizationCollection.doc(data["organizationId"]).update({
        "license_type" : data["licenseType"],
        "license" : data["license"]
      });
   final organizationSnapshot = await organizationCollection.doc(data["organizationId"]).get();
   final Organization organization = Organization.fromJson(organizationSnapshot.data() as Map<String,dynamic>);
   return organization;
    }catch(e){
      throw Exception(e.toString());
    }
  }




  @override
  Future<List<Service>> getServices(String organizationId) async{
  try{

    final servicesSnapshots = await servicesCollection.where("organization_id",isEqualTo: organizationId).get();
    final List<Service> services = servicesSnapshots.docs.map((doc) => Service.fromJson(doc.data() as Map<String,dynamic>)).toList();
    return services;

  }catch(e){
    throw Exception(e.toString());
  }
  }



  @override
  Future<Map<String,dynamic>> addService(Service service) async{
   try{
    var checkService = await servicesCollection.where("organization_id",isEqualTo: service.organizationId).where("name",isEqualTo: service.name).get();
    if(checkService.size > 0){
     return {"status" : false,"message" : "you have already created this service"};
    }else{
     await servicesCollection.doc(service.id).set(service.toJson());
    return {"status" : true,"service" : service};
    }
   }catch(e){
    throw Exception(e.toString());
   }

  }




  @override
  Future<Service> updateService(Map<String, dynamic> data, String serviceId)async{
   try{
     if(data["image"] != ""){
      await servicesCollection.doc(serviceId).update({
        "image" : data["image"]
      });
     }

     if(data["name"] != ""){
      await servicesCollection.doc(serviceId).update({
        "name" : data["name"]
      });
     }

     if(data["description"] != ""){
      await servicesCollection.doc(serviceId).update({
        "description": data["description"]
      });
     }
     final serviceSnapshot = await servicesCollection.doc(serviceId).get();
     final Service service = Service.fromJson(serviceSnapshot.data() as Map<String,dynamic>);
     return service;
   }catch(e){
    throw Exception(e.toString());
   }
  }



  @override
  Future<String> deleteService(Service service) async{
    try{
      await servicesCollection.doc(service.id).delete();
      return "service deleted successfully";
    }catch(e){
      throw Exception(e.toString());
    }
  }



  @override
  Future<Map<String,dynamic>> createStaff(
   Map user,
  ) async {
      FirebaseApp secondaryApp = await Firebase.initializeApp(
  name: 'SecondaryApp',
  options: Firebase.app().options,
);
    try {
        // register user in auth with email and password
        UserCredential cred = await FirebaseAuth.instanceFor(app: secondaryApp).createUserWithEmailAndPassword(
          email: user["email"],
          password: user["password"],
        );
        // add user to your  firestore database
       // print(cred.user!.uid);
        await userCollection.doc(cred.user!.uid).set({
           'title' : user["title"],
          'name': user["name"],
          'uid': cred.user!.uid,
          'email': user["email"],
          'wallet' : 0.00,
           'phone' : user["phone"],
           'country' : user["country"],
           'state' : user["state"],
           'city' :  user["city"],
           'address' : "",
           "position" : "",
           'age' :     0,
           'gender' : '',
           'image' : "no image",
           'status' : "registered",
           'usertype' : user["usertype"],
           "terms" : false,
           "online_status" : "offline"
        });
        await secondaryApp.delete();
       return {"status":true,"uid":cred.user!.uid};
    } on FirebaseAuthException catch (e) {
  if (e.code == 'weak-password') {
     return {"status":false,"message":'The password provided is too weak'};
  } else if (e.code == 'email-already-in-use') {
     return {"status":false,"message":'An account already exists for this email.'};
  }
} catch (err) {
      String error =  err.toString();
      return {"status":false,"message":error};
    }
   return {"status":"option","message":"completed"};
  }





  @override
  Future<String> addStaff(Staff staff,StaffSalary staffSalary) async{
    try{
      await staffsCollection.doc(staff.id).set(staff.toJson());
      await salaryCollection.doc(staffSalary.id).set(staffSalary.toJson());
      return staff.id;
    }catch(e){
      throw Exception(e.toString());
    }
  }



  @override
  Future<String> completeStaffDetails(Map<String, dynamic> data,String staffId) async{
    try{
      await userCollection.doc(staffId).update({
        "image" : data["image"],
        "age" : data["age"],
        "address" : data["address"],
        "gender" : data["gender"]
      });
      return "staff registration completed";
    }catch(e){
      throw Exception(e.toString());
    }
  }






  @override
  Future<List<Booking>> staffBookings(String staffId) async{
    try{
      final bookingsSnapshots = await bookingsCollection.where("staff_id",isEqualTo: staffId).get();
      final List<Booking> bookings = bookingsSnapshots.docs.map((doc) => Booking.fromJson(doc.data() as Map<String,dynamic>)).toList();
      return bookings;
    }catch(e){
      throw Exception(e.toString());
    }
  }

  @override
  Future<List<Patients>> staffPatients(String staffId) async{
    try{
      final patientsSnapshot = await patientsCollection.where('staff_id',isEqualTo: staffId).get();
      final List<Patients> patients = patientsSnapshot.docs.map((doc) => Patients.fromJson(doc.data() as  Map<String,dynamic>)).toList();
      return patients;
    }catch(e){
      throw Exception(e.toString());
    }
  }



  @override
  Future<String> deleteStaffSchedule(Schedule schedule) async{
    try{
      await scheduleCollection.doc(schedule.id).delete();
      return "schedule deleted successfully";
    }catch(e){
      throw Exception(e.toString());
    }
  }



  @override
  Future<Staff> getStaff(String staffId) async{
   try{
    final staffSnapshot = await staffsCollection.doc(staffId).get();
    final Staff staff = Staff.fromJson(staffSnapshot.data() as Map<String,dynamic>);
    return staff;
   }catch(e){
    throw Exception(e.toString());
   }
  }


  @override
  Future<List<OrganizationTransaction>> staffPayments(String staffId,String organizationId) async{
   try{
    final paymentsSnapshot = await transactionCollection.where("payment_reason",isEqualTo: "salary").where("organization_id",isEqualTo: organizationId).where("receiver",isEqualTo: staffId).get();
    final List<OrganizationTransaction> payments = paymentsSnapshot.docs.map((doc) => OrganizationTransaction.fromJson(doc.data() as Map<String,dynamic>)).toList();
    return payments;
   }catch(e){
    throw Exception(e.toString());
   }
  }

  @override
  Future<StaffSalary> staffSalary(String staffId, String organizationId) async{
   try{
    final salarySnapshot = await salaryCollection.where("organization_id",isEqualTo: organizationId).where("staff_id",isEqualTo: staffId).get();
    final StaffSalary salary =  StaffSalary.fromJson(salarySnapshot.docs[0].data() as Map<String,dynamic>);
    return salary;
   }catch(e){
    throw Exception(e.toString());
   }
  }



  @override
  Future<StaffSalary> updateSalary(StaffSalary oldSalary, String paymentMethod, double newAmount) async{
  try{
    await salaryCollection.doc(oldSalary.id).update({
      "payment_method" : paymentMethod,
      "amount" : newAmount
    });
    final salarySnapshot = await salaryCollection.doc(oldSalary.id).get();
    final StaffSalary newSalary = StaffSalary.fromJson(salarySnapshot.data() as Map<String,dynamic>);
    return newSalary;
  }catch(e){
    throw Exception(e.toString());
  }
  }



  @override
  Future<Map<String, dynamic>> paySalary(StaffSalary salary, String directorId, OrganizationTransaction transaction) async{
   Map<String,dynamic>? responseData;
    try{
      var user = await userCollection.doc(salary.staffId).get();
 var newStaffWallet = user["wallet"] + salary.amount;
 var directorDetails = await userCollection.doc(directorId).get();
  var  newDirectorWallet = directorDetails["wallet"] - salary.amount;
 await userCollection.doc(user["uid"]).update({
  "wallet" : newStaffWallet
 });

  await FirebaseFirestore.instance.collection("users").doc(directorId).update({
  "wallet" : newDirectorWallet
 });

 await transactionCollection.doc(transaction.id).set(transaction.toJson());

 final directorSnapshot = await userCollection.doc(directorId).get();
 final AppUser newDirectorDetails = AppUser.fromJson(directorSnapshot.data() as Map<String,dynamic>);
 responseData = {"status" : true,"newSalary": transaction,"newDirectorDetails": newDirectorDetails};
 return responseData;
    }catch(e){
      throw Exception(e.toString());
    }
  }



  @override
  Future<List<Patients>> getPatients(String organizationId) async{
   try{
    final patientsSnapshots = await patientsCollection.where("organization_id",isEqualTo: organizationId).get();
   // print(patientsSnapshots.docs[0]["name"]);
    final List<Patients> patients = patientsSnapshots.docs.map((doc) => Patients.fromJson(doc.data() as Map<String,dynamic>)).toList();
    return patients;
   }catch(e){
    throw Exception(e.toString());
   }
  }


  @override
  Future<List<Booking>> getPatientBookings(String patientId, String organizationId) async{
   try{
     final bookingsSnapshots = await bookingsCollection.where("user_id",isEqualTo: patientId).where("organization_id",isEqualTo: organizationId).get();
     final List<Booking> bookings = bookingsSnapshots.docs.map((doc) => Booking.fromJson(doc.data() as Map<String,dynamic>)).toList();
     return bookings;
   }catch(e){
    throw(Exception(e.toString()));
   }
  }


  @override
  Future<List<BookingAppointment>> getPatientAppointments(String patientId, String organizationId) async{
   try{
    final appointmentSnapshots = await appointmentCollection.where("user_id",isEqualTo: patientId).get();
    final List<BookingAppointment> appointments = appointmentSnapshots.docs.map((doc) => BookingAppointment.fromJson(doc.data() as Map<String,dynamic>)).toList();
    return appointments;
   }catch(e){
    throw(Exception(e.toString()));
   }
  }


  @override
  Future<bool> checkPatient(String OrganizationId, String userId) async{
    try{
      var getPatients = await patientsCollection.where("organization_id",isEqualTo: OrganizationId).where("user_id",isEqualTo: userId).get();
      if(getPatients.size == 0){
        return  false;
      }else{
        return true;
      }
    }catch(e){
      throw(Exception(e.toString()));
    }
  }




}