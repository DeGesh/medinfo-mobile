import 'dart:typed_data';

import 'package:degesh/data/models/booking.dart';
import 'package:degesh/data/models/booking_appointment.dart';
import 'package:degesh/data/models/director_notification.dart';
import 'package:degesh/data/models/education.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/data/models/patients.dart';
import 'package:degesh/data/models/schedule.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/data/models/user_notification.dart';
import 'package:degesh/data/models/work_experience.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';


class BookingRepoImp implements BookingRepo{

  CollectionReference providersCollection = FirebaseFirestore.instance.collection("organizations");
  CollectionReference bookingCollection = FirebaseFirestore.instance.collection("bookings");
 CollectionReference appointmentCollection = FirebaseFirestore.instance.collection("booking_appointments");
 CollectionReference staffsCollection = FirebaseFirestore.instance.collection("staffs");
 CollectionReference staffEducationCollection = FirebaseFirestore.instance.collection("education");
 CollectionReference staffScheduleCollection = FirebaseFirestore.instance.collection("schedules");
 CollectionReference staffExperienceCollection = FirebaseFirestore.instance.collection("work_experience");
 CollectionReference patientsCollection = FirebaseFirestore.instance.collection("patients");
 CollectionReference directorNotificationCollection = FirebaseFirestore.instance.collection("director_notifications");

  @override
  Future<List<Organization>> getAllProviders(int? limit) async{
      try{
        if(limit == null){
       final providersSnapshot = await providersCollection.where("status",isEqualTo: "active").orderBy("views",descending: true).get();
     final List<Organization> providers = providersSnapshot.docs.map((doc) => Organization.fromJson(doc.data() as Map<String,dynamic>)).toList();
     return providers;
        }else{
     final providersSnapshot = await providersCollection.where("status",isEqualTo: "active").orderBy("views",descending: true).limit(limit).get();
     final List<Organization> providers = providersSnapshot.docs.map((doc) => Organization.fromJson(doc.data() as Map<String,dynamic>)).toList();
     return providers;
        }
      }catch(e){
        throw Exception(e.toString());
      }
  
  }


  @override
  Future<Organization> getProvider(String providerId) async{
   try{
    final providerSnapshot = await providersCollection.doc(providerId).get();
    final Organization provider = Organization.fromJson(providerSnapshot.data() as Map<String,dynamic>);
    return provider;
   }catch(e){
    throw Exception(e.toString());
   }
  }


  @override
  Future<List<Organization>> getProvidersByCity(String city,int? limit) async{
     try{
         if(limit == null){
       final providersSnapshot = await providersCollection.where("city",isEqualTo: city).where("status",isEqualTo: "active").orderBy("views",descending: true).get();
     final List<Organization> providers = providersSnapshot.docs.map((doc) => Organization.fromJson(doc.data() as Map<String,dynamic>)).toList();
     return providers;
        }else{
     final providersSnapshot = await providersCollection.where("city",isEqualTo: city).where("status",isEqualTo: "active").orderBy("views",descending: true).limit(limit).get();
     final List<Organization> providers = providersSnapshot.docs.map((doc) => Organization.fromJson(doc.data() as Map<String,dynamic>)).toList();
     return providers;
        }
      }catch(e){
        throw Exception(e.toString());
      }
  }


  @override
  Future<List<Organization>> getProvidersByCountry(String country,int? limit) async{
      try{
        if(limit == null){
       final providersSnapshot = await providersCollection.where("country",isEqualTo: country).where("status",isEqualTo: "active").orderBy("views",descending: true).get();
     final List<Organization> providers = providersSnapshot.docs.map((doc) => Organization.fromJson(doc.data() as Map<String,dynamic>)).toList();
     return providers;
        }else{
     final providersSnapshot = await providersCollection.where("country",isEqualTo: country).where("status",isEqualTo: "active").orderBy("views",descending: true).limit(limit).get();
     final List<Organization> providers = providersSnapshot.docs.map((doc) => Organization.fromJson(doc.data() as Map<String,dynamic>)).toList();
     return providers;
        }
      }catch(e){
        throw Exception(e.toString());
      }
   
    
  }

  @override
  Future<List<Organization>> getProvidersByState(String state,int? limit) async{
      try{
        if(limit == null){
       final providersSnapshot = await providersCollection.where("state",isEqualTo: State).where("status",isEqualTo: "active").orderBy("views",descending: true).get();
     final List<Organization> providers = providersSnapshot.docs.map((doc) => Organization.fromJson(doc.data() as Map<String,dynamic>)).toList();
     return providers;
        }else{
     final providersSnapshot = await providersCollection.where("state",isEqualTo: state).where("status",isEqualTo: "active").orderBy("views",descending: true).limit(limit).get();
     final List<Organization> providers = providersSnapshot.docs.map((doc) => Organization.fromJson(doc.data() as Map<String,dynamic>)).toList();
     return providers;
        }
      }catch(e){
        throw Exception(e.toString());
      }
  }


  @override
  Future<List<BookingAppointment>> getUserAppointments(String userId) async{
    try{
      final  appointmentsSnapshot = await appointmentCollection.where("user_id",isEqualTo: userId).get();
      final List<BookingAppointment> appointments = appointmentsSnapshot.docs.map((doc) => BookingAppointment.fromJson(doc.data() as Map<String,dynamic>)).toList();
      return appointments;
    }catch(e){
      throw Exception(e.toString());
    }
  }

  @override
  Future<List<Booking>> getUserBookings(String userId) async{
   try{
     final bookingSnapshot = await bookingCollection.where("user_id",isEqualTo: userId).orderBy("created",descending:true).get();
     final List<Booking> bookings = bookingSnapshot.docs.map((doc) => Booking.fromJson(doc.data() as Map<String,dynamic>)).toList();
      return bookings;
   }catch(e){
throw Exception(e.toString());
   }
  }



  @override
  Future<BookingAppointment?> getUserLatestAppointment(String userId)  async{
   try{
    final appointmentSnapshot = await appointmentCollection.where("user_id",isEqualTo: userId).orderBy("appointment_id",descending: false).limit(1).get();
    if(appointmentSnapshot.size > 0){
      final BookingAppointment appointment = BookingAppointment.fromJson(appointmentSnapshot.docs[0].data() as Map<String,dynamic>);
      return appointment;
    }else{
      return null;
    }
   }catch(e){
    throw Exception(e.toString());
   }
  }


  @override
  Future<Booking?> getUserLatestBooking(String userId) async{
    try{
      final bookingSnapshot = await bookingCollection.where("user_id",isEqualTo: userId).orderBy("created",descending:false).limit(1).get();
      if(bookingSnapshot.size > 0){
        Booking latestBooking = Booking.fromJson(bookingSnapshot.docs[0].data() as Map<String,dynamic>);
        return latestBooking;
      }else{
        return null;
      }
    }catch(e){
      throw Exception(e.toString());
    }
  }





  @override
  Future<List<Staff>> getServiceProvidersStaffs(String organizationId) async{
   try{
    final staffsSnapshot = await staffsCollection.where("organization_id",isEqualTo: organizationId).get();
    final List<Staff> staffs = staffsSnapshot.docs.map((doc) => Staff.fromJson(doc.data() as Map<String,dynamic>)).toList();
    return staffs;
   }catch(e){
    throw Exception(e.toString());
   }
  }

  @override
  Future<Staff> getStaff(String staffId)  async{
   final staffSnapshot = await staffsCollection.doc(staffId).get();
   final Staff staff = Staff.fromJson(staffSnapshot.data() as Map<String,dynamic>);
   return staff;
  }




  @override
  Future<String> rateServiceProvider(String providerId, String uid,int rating) async{
     try{
       var checkBooking = await bookingCollection.where("organization_id",isEqualTo:providerId).where("user_id",isEqualTo:uid).where("status",isEqualTo:"completed").get();
         if(checkBooking.size == 0){
        return "You have not completed booking session with service provider";
         }else{
           await providersCollection.doc(providerId).update({
                      "rating" : rating
                    });
          return "rating submitted";
         }
                 
     }catch(e){
      throw Exception(e.toString());
     }
  }



    @override
  Future<List<Education>> getStaffEducation(String staffId) async{
   try{
    final educationSnapshots = await staffEducationCollection.where("staff_id",isEqualTo: staffId).get();
    final List<Education> staffEducation = educationSnapshots.docs.map((doc) => Education.fromJson(doc.data() as Map<String,dynamic>)).toList();
    return staffEducation;
   }catch(e){
    throw Exception(e.toString());
   }
  }



  @override
  Future<List<Schedule>> getStaffSchedules(String staffId) async{
  try{
    final scheduleSnapshot = await staffScheduleCollection.where("staff_id",isEqualTo: staffId).get();
    final List<Schedule> staffSchedules = scheduleSnapshot.docs.map((doc) => Schedule.fromJson(doc.data() as Map<String,dynamic>)).toList();
    return staffSchedules;
  }catch(e){
    throw Exception(e.toString());
  }
  }



  @override
  Future<List<WorkExperience>> getStaffWorkExperience(String staffId) async{
   try{
    final experienceSnapshots = await staffExperienceCollection.where('staff_id',isEqualTo: staffId).get();
    final List<WorkExperience> staffExperience = experienceSnapshots.docs.map((doc) => WorkExperience.fromJson(doc.data() as Map<String,dynamic>)).toList();
    return staffExperience;
   }catch(e){
    throw Exception(e.toString());
   }
  }




  @override
  Future<String> completeBooking(Booking booking, Patients patients,DirectorNotification notification) async{
   try{
    final checkPatientsSnapshot = await patientsCollection.where("organization_id",isEqualTo: booking.organizationId).where("user_id",isEqualTo: booking.userId).get();
    if(checkPatientsSnapshot.size == 0){
      await patientsCollection.doc(patients.id).set(patients.toJson());
    }
    await bookingCollection.doc(booking.id).set(booking.toJson());
    await directorNotificationCollection.doc(notification.id).set(notification.toJson());
    return "booking saved successfully";
   }catch(e){
    throw Exception(e.toString());
   }
  }



  
  @override
  Future<Booking> completeStaffBooking(Booking booking, Patients patients,DirectorNotification notification) async{
   try{
    final checkPatientsSnapshot = await patientsCollection.where("organization_id",isEqualTo: booking.organizationId).where("user_id",isEqualTo: booking.userId).get();
    if(checkPatientsSnapshot.size == 0){
      await patientsCollection.doc(patients.id).set(patients.toJson());
    }
    await bookingCollection.doc(booking.id).set(booking.toJson());
    await directorNotificationCollection.doc(notification.id).set(notification.toJson());
    return booking;
   }catch(e){
    throw Exception(e.toString());
   }
  }




 //director dashboards

  @override
  Future<Map<String,dynamic>> getServiceProviderDataFromDirector(String directorId) async{
    Map<String,dynamic> responseData;
   try{
     final organizationSnapshot = await providersCollection.where("director_id",isEqualTo: directorId).get();
     if(organizationSnapshot.size == 0){
      responseData = {"status" : false,"message" : "organization does not exist"};
     }else{
      Organization organization = Organization.fromJson(organizationSnapshot.docs[0].data() as Map<String,dynamic>);
      responseData = {"status" : true,"organization" : organization};
     }
      return responseData;
   }catch(e){
    throw Exception(e.toString());
   }
  }


  @override
  Future<List<Booking>> getProviderBookings(String organizationId) async{
   try{
    final bookingsSnapshot = await bookingCollection.where("organization_id",isEqualTo: organizationId).orderBy("created",descending: true).get();
    final List<Booking> bookings = bookingsSnapshot.docs.map((doc) => Booking.fromJson(doc.data() as Map<String,dynamic>)).toList();
    return bookings;
   }catch(e){
    throw Exception(e.toString());
   }
     }


  @override
  Future<String> completeBookingSetup(Map<String, dynamic> data, BookingAppointment appointment, UserNotification notification) async{
   try{
    await bookingCollection.doc(data["booking_id"]).update({
      "staff_id" : data["staff_id"],
      "amount" : data["amount"],
      "schedule_id" : data["schedule_id"],
      
    });

              await appointmentCollection.doc(appointment.id).set(
                appointment.toJson()
              );
    
             var directorNotification = await FirebaseFirestore.instance.collection("director_notifications").where("notification_type",isEqualTo: "user booking").where("identification_id",isEqualTo:data["booking_id"]).get();
             await FirebaseFirestore.instance.collection("director_notifications").doc(directorNotification.docs[0]["notification_id"]).update({
              "status" : "viewed"
             });

             await FirebaseFirestore.instance.collection("user_notifications").doc(notification.id).set(notification.toJson());

             //satff

             return "booking setup successfully";





   }catch(e){
    throw Exception(e.toString());
   }
  }



  @override
  Future<List<BookingAppointment>> getBookingAppointments(String bookingId) async{
    try{
      final appointmentSnapshots = await appointmentCollection.where("booking_id",isEqualTo: bookingId).get();
      final List<BookingAppointment> appointments = appointmentSnapshots.docs.map((doc) => BookingAppointment.fromJson(doc.data() as Map<String,dynamic>)).toList();
      return appointments;
    }catch(e){
      throw Exception(e.toString());
    }
}



@override
  Future<BookingAppointment> activateAppointment(BookingAppointment appointment) async{
    try{
      await appointmentCollection.doc(appointment.id).update({
        "status" : "active"
      });
      final appointmentSnapshot = await appointmentCollection.doc(appointment.id).get();
      final BookingAppointment appointmentData = BookingAppointment.fromJson(appointmentSnapshot.data() as Map<String,dynamic>);
      return appointmentData;
    }catch(e){
      throw Exception(e.toString());
    }
  }



  @override
  Future<BookingAppointment> saveRecommendation(String recommendation, String appointmentId) async{
     try{
      await appointmentCollection.doc(appointmentId).update({
        "staff_recommendation" : recommendation
      });
      final appointmentSnapshot = await appointmentCollection.doc(appointmentId).get();
      final BookingAppointment appointmentData = BookingAppointment.fromJson(appointmentSnapshot.data() as Map<String,dynamic>);
      return appointmentData;
    }catch(e){
      throw Exception(e.toString());
    }
  }



   @override
  Future<BookingAppointment> savePrescription(String prescription, String appointmentId) async{
     try{
      await appointmentCollection.doc(appointmentId).update({
        "staff_prescription" : prescription
      });
      final appointmentSnapshot = await appointmentCollection.doc(appointmentId).get();
      final BookingAppointment appointmentData = BookingAppointment.fromJson(appointmentSnapshot.data() as Map<String,dynamic>);
      return appointmentData;
    }catch(e){
      throw Exception(e.toString());
    }
  }

  @override
  Future<Map<String,dynamic>> saveSignature(Uint8List signature, String appointmentId) async{
       Map<String,dynamic>? responseData;
    try{
        Reference reference = FirebaseStorage.instance.ref().child('images/${DateTime.now().microsecondsSinceEpoch}.png');
        await reference.putData(signature!).whenComplete(() async {
          var imageurl = await reference.getDownloadURL();
          await FirebaseFirestore.instance.collection("booking_appointments").doc(appointmentId).update({
            "patient_attendance" : imageurl,
            "status" : "completed"
          });

           var latestAppointment = await FirebaseFirestore.instance.collection("booking_appointments").doc(appointmentId).get();
          var checkAppointment = await FirebaseFirestore.instance.collection("booking_appointments").where("booking_id",isEqualTo: latestAppointment["booking_id"]).where("status",isEqualTo: "pending").get();
          if(checkAppointment.size == 0){
            await FirebaseFirestore.instance.collection("bookings").doc(appointmentId).update({
              "status" : "completed"
            });
          }
      
      
              final BookingAppointment appointment = BookingAppointment.fromJson(latestAppointment.data() as Map<String,dynamic>);
              responseData = {"status" : true,"appointment" : appointment};
        });

        return responseData!;
    }catch(e){
      throw Exception(e.toString());
    }
  }



}