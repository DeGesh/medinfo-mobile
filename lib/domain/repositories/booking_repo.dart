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

abstract class BookingRepo{
  Future<List<Organization>> getProvidersByCountry(String country,int? limit);
   Future<List<Organization>> getProvidersByCity(String city,int? limit);
     Future<List<Organization>> getProvidersByState(String state,int? limit);
       Future<List<Organization>> getAllProviders(int? limit);
    Future<Organization> getProvider(String providerId);

     Future<List<Booking>> getUserBookings(String userId);
     Future<List<BookingAppointment>> getUserAppointments(String userId);
    Future<Booking?> getUserLatestBooking(String userId);
    Future<BookingAppointment?> getUserLatestAppointment(String userId);
    Future<List<BookingAppointment>> getBookingAppointments(String bookingId);
    


    //for providers
    Future<List<Staff>> getServiceProvidersStaffs(String organizationId);
    Future<Staff> getStaff(String staffId);
    Future<String> rateServiceProvider(String providerId,String uid,int rating);
    Future<List<Education>> getStaffEducation(String staffId);
    Future<List<WorkExperience>> getStaffWorkExperience(String staffId);
    Future<List<Schedule>> getStaffSchedules(String staffId);
    Future<String> completeBooking(Booking booking,Patients patients,DirectorNotification notification);
     Future<Booking> completeStaffBooking(Booking booking,Patients patients,DirectorNotification notification);

    //for directors
    Future<Map<String,dynamic>> getServiceProviderDataFromDirector(String directorId);
    Future<List<Booking>> getProviderBookings(String organizationId);
    Future<String> completeBookingSetup(Map<String,dynamic> data,BookingAppointment appointment,UserNotification notification);
   Future<BookingAppointment> activateAppointment(BookingAppointment appointment);
   Future<BookingAppointment> saveRecommendation(String recommendation,String appointmentId);
    Future<BookingAppointment> savePrescription(String prescription,String appointmentId);
    Future<Map<String,dynamic>> saveSignature(Uint8List signature,String appointmentId);

   
  

}