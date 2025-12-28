import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/organization_transaction.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/data/models/staff_salary.dart';

abstract class DirectorStaffPaymentStates{}
class DirectorStaffPaymentsInitial extends DirectorStaffPaymentStates{}
class GettingStaffPayments extends DirectorStaffPaymentStates{}
class GetStaffPaymentsError extends DirectorStaffPaymentStates{
  final String message;
  GetStaffPaymentsError(this.message);
}

class GetStaffPaymentsSuccess extends DirectorStaffPaymentStates{
  final AppUser staffUserDetails;
  final StaffSalary salaryDetails;
  final List<OrganizationTransaction> payments;
  GetStaffPaymentsSuccess(this.payments,this.salaryDetails,this.staffUserDetails);
}


class UpdatingSalary extends DirectorStaffPaymentStates{}
class UpdateSalaryError extends DirectorStaffPaymentStates{
  final String message;
  UpdateSalaryError(this.message);
}

class UpdateSalarySuccess extends DirectorStaffPaymentStates{
  final StaffSalary newSalary;
  UpdateSalarySuccess(this.newSalary);
}