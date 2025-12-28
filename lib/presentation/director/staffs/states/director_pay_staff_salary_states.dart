import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/organization_transaction.dart';


abstract class DirectorPayStaffSalaryStates{}
class DirectorPayStaffSalaryInitial extends DirectorPayStaffSalaryStates{}
class PayingStaffSalary extends DirectorPayStaffSalaryStates{}
class PayStaffSalaryError extends DirectorPayStaffSalaryStates{
  final String message;
  PayStaffSalaryError(this.message);
}

class PayStaffSalarySuccess extends DirectorPayStaffSalaryStates{
  final OrganizationTransaction paidSalary;
  final AppUser newDirectorDetails;
  PayStaffSalarySuccess(this.paidSalary,this.newDirectorDetails);
}