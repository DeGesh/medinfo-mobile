import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/organization_transaction.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/data/models/staff_salary.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/domain/repositories/organization_repo.dart';
import 'package:degesh/presentation/director/staffs/states/director_staff_payment_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DirectorStaffPaymentBloc extends Cubit<DirectorStaffPaymentStates>{
  final OrganizationRepo organizationRepo;
  final AppUserRepo appUserRepo;
  DirectorStaffPaymentBloc({required this.appUserRepo,required this.organizationRepo}) : super(DirectorStaffPaymentsInitial());

  List<OrganizationTransaction> staffPayments = [];
  StaffSalary salaryDetails = StaffSalary(id: "", amount: 0, organizationId: "", paymentMethod: "", staffId: "");
   AppUser appUser = AppUser(address: "", age: 0, city: "", country: "", email: "", gender: "", image: "", name: "", phone: "", position: "", state: "", status: "", terms: false, title: "",uid: "", usertype: "", wallet: 0.0, onlineStatus: "");
  void getStaffPaymentDetails(String staffId,String organizationId) async{
    try{
    emit(GettingStaffPayments());
    AppUser? staffUserDetails = await appUserRepo.getUserById(staffId);
    StaffSalary salaryDetailsData = await organizationRepo.staffSalary(staffId,organizationId);
    List<OrganizationTransaction> staffPaymentData = await organizationRepo.staffPayments(staffId, organizationId);
    staffPayments = staffPaymentData;
    appUser = staffUserDetails!;
    salaryDetails = salaryDetailsData;
    emit(GetStaffPaymentsSuccess(staffPayments, salaryDetails, appUser));
    }catch(e){
      emit(GetStaffPaymentsError(e.toString()));
    }

  }

  addPayment(OrganizationTransaction payment){
    staffPayments.insert(0, payment);
     emit(GetStaffPaymentsSuccess(staffPayments, salaryDetails, appUser));
  }



  void UpdateSalary(StaffSalary salary,String paymentMethod,double newAmount) async{
    try{
      emit(UpdatingSalary());
      StaffSalary newSalary = await organizationRepo.updateSalary(salary, paymentMethod, newAmount);
      emit(UpdateSalarySuccess(newSalary));
    }catch(e){
      emit(UpdateSalaryError(e.toString()));
    }
  }



  changeSalary(StaffSalary newSalary){
    salaryDetails = newSalary;
     emit(GetStaffPaymentsSuccess(staffPayments, salaryDetails, appUser));
  }


  void paySalary(String staffId,StaffSalary salary) async{}



}