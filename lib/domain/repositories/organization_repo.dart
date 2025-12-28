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

abstract class OrganizationRepo{
  Future<Organization> createOrganization(Organization organization);
  Future<Organization> updateOrganization(Map<String,dynamic> data,String? newLogo,String organizationId);
  Future<Organization> updateLicense(Map<String,dynamic> data);
  Future<List<Service>> getServices(String organizationId);
  Future<Map<String,dynamic>> addService(Service service);
  Future<Service> updateService(Map<String,dynamic> data, String serviceId);
  Future<String> deleteService(Service service);
  Future<Map<String,dynamic>> createStaff(Map user);
  Future<String> addStaff(Staff staff,StaffSalary staffSalary);
  Future<String> completeStaffDetails(Map<String,dynamic> data,String StaffId);
  Future<List<Patients>> staffPatients(String staffId);
  Future<List<Booking>> staffBookings(String staffId);
  Future<Staff> getStaff(String staffId);
  Future<List<OrganizationTransaction>> staffPayments(String staffId,String organizationId);
  Future<StaffSalary> staffSalary(String staffId,String organizationId);
  Future<String> deleteStaffSchedule(Schedule schedule);
  Future<StaffSalary> updateSalary(StaffSalary oldSalary,String paymentMethod,double newAmount);
  Future<Map<String,dynamic>> paySalary(StaffSalary salary,String directorId,OrganizationTransaction transaction);
  Future<List<Patients>> getPatients(String organizationId);
  Future<List<Booking>> getPatientBookings(String patientId,String organizationId);
  Future<List<BookingAppointment>> getPatientAppointments(String patientId,String organizationId);
  Future<bool>checkPatient(String OrganizationId,String userId);

  
}