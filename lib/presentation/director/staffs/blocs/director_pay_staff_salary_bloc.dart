import 'package:degesh/data/models/organization_transaction.dart';
import 'package:degesh/data/models/staff_salary.dart';
import 'package:degesh/domain/repositories/organization_repo.dart';
import 'package:degesh/presentation/director/staffs/states/director_pay_staff_salary_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DirectorPayStaffSalaryBloc extends Cubit<DirectorPayStaffSalaryStates>{
  final OrganizationRepo organizationRepo;
  DirectorPayStaffSalaryBloc({required this.organizationRepo}) : super(DirectorPayStaffSalaryInitial());


  void paySalary(StaffSalary salary,String directorId,OrganizationTransaction transaction) async{
    try{
      emit(PayingStaffSalary());
      Map<String,dynamic> responseData = await organizationRepo.paySalary(salary, directorId, transaction);
      if(responseData["status"] == true){
        emit(PayStaffSalarySuccess(responseData["newSalary"], responseData["newDirectorDetails"]));
      }else{
        emit(PayStaffSalaryError("staff salary couldd not be processed, please try again later"));
      }
    }catch(e){
      emit(PayStaffSalaryError(e.toString()));
    }
  }
}