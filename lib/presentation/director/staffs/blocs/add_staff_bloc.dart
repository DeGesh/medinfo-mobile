import 'dart:io';

import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/service.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/data/models/staff_salary.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/domain/repositories/organization_repo.dart';
import 'package:degesh/domain/repositories/storage_repo.dart';
import 'package:degesh/presentation/director/staffs/states/add_staff_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddStaffBloc extends Cubit<AddStaffStates>{
  final OrganizationRepo organizationRepo;
  final StorageRepo storageRepo;
  AddStaffBloc({required this.organizationRepo,required this.storageRepo}) : super(AddStaffInitial());
  List<Service> services = [];
  Service service = Service(id: "", description: "", image: "", name: "", organizationId: "");


  void getServices(String organizationId) async{
    try{
      emit(GettingServices());
      List<Service> servicesData = await organizationRepo.getServices(organizationId);
      services = servicesData;
      service = servicesData[0];
      emit(GetServicesSuccess(services,service));
    }catch(e){
      emit(GetServicesError(e.toString()));
    }
  }

  updateService(Service service){
    service = service;
  
  }


  void addStaff(Staff staff,Map staffUser,StaffSalary salary) async {
    try{
      emit(AddingStaff());
      var responsedata = await organizationRepo.createStaff(staffUser);
      if(responsedata["status"] == true){
        String uid = responsedata["uid"];
        final Staff finalStaff = staff.copyWith(id:uid);
        final StaffSalary finalSalary = salary.copyWith(staffId: uid);
        String finalUid = await organizationRepo.addStaff(finalStaff, finalSalary);
        emit(AddStaffSuccess(finalUid));
      }else{
        emit(AddStaffError(responsedata["message"]));
      }

    }catch(e){
      emit(AddStaffError(e.toString()));
    }
  }



  void completeStaffDetails(File image,Map<String,dynamic> data,String staffId) async{
    try{
      emit(CompletingStaffDetails());
      Map<String ,dynamic> responseData = await storageRepo.uploadImage(image, "images");
      if(responseData["status"] == true){
        String imageUrl = responseData["imageurl"];
        Map<String,dynamic> finalData = {
          "image" : imageUrl,
           "age" : data["age"],
           "address" : data["address"],
           "gender" : data["gender"]
        };
        String finalResponse = await organizationRepo.completeStaffDetails(finalData, staffId);
        if(finalResponse == "staff registration completed"){
          emit(CompleteStaffDetailsSuccess("staff registration completed"));
        }else{
          emit(CompleteStaffDetailsError("staff details could not be completed. please try again later"));
        }
      }else{
        emit(CompleteStaffDetailsError("staff image could not be uploaded, please try again later"));
      }

    }catch(e){
      emit(CompleteStaffDetailsError(e.toString()));
    }
  }






}


