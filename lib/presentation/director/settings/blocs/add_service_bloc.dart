import 'dart:io';

import 'package:degesh/data/models/service.dart';
import 'package:degesh/domain/repositories/organization_repo.dart';
import 'package:degesh/domain/repositories/storage_repo.dart';
import 'package:degesh/presentation/director/settings/states/add_service_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddServiceBloc extends Cubit<AddServiceStates>{
  final OrganizationRepo organizationRepo;
  final StorageRepo storageRepo;
  AddServiceBloc({required this.organizationRepo,required this.storageRepo}) : super(AddServiceInitial());


  void addService({required Service service,File? image}) async{
    try{
      emit(AddingService());
      if(image != null){
        Map<String,dynamic> responseData = await storageRepo.uploadImage(image, "images");
        if(responseData["status"] == true){
          String imageUrl = responseData["imageurl"];
          final Service finalService = service.copyWith(image:imageUrl);
        Map<String,dynamic> responseService = await organizationRepo.addService(finalService);
        if(responseService["status"] == true){
            emit(AddServiceSuccess(responseService["service"]));
        }else{
          emit(AddServiceError(responseService["message"]));
        }
        }else{
          emit(AddServiceError("service could not be added, please try again later"));
        }
      }else{
       Map<String,dynamic> responseService = await organizationRepo.addService(service);
       if(responseService["status"] == true){
         emit(AddServiceSuccess(responseService["service"]));
       }else{
        emit(AddServiceError(responseService["message"]));
       }
      }
    }catch(e){
      emit(AddServiceError(e.toString()));
    }
  }



    void updateService({File? image,required Map<String,dynamic> data,required Service service,required int serviceIndex}) async{
      if(image != null){
        if(service.image == ""){
          Map<String,dynamic> responseData = await storageRepo.uploadImage(image, "images");
          if(responseData["status"] == true){
            String imageUrl = responseData["imageurl"];
            final Map<String,dynamic> finalData = {
              "image" : imageUrl,
              "name" : data["name"],
              "description" : data["description"]
            };
            Service responseService = await organizationRepo.updateService(finalData, service.id);
            emit(UpdateServiceSuccess(responseService, serviceIndex));
          }else{
            emit(UpdateServiceError("service image could not be uploaded, please try again"));
          }
        }else{
          Map<String,dynamic> responseData = await storageRepo.updateImage(image, service.image);
          if(responseData["status"] == true){
           String imageUrl = responseData["imageurl"];
             final Map<String,dynamic> finalData = {
              "image" : imageUrl,
              "name" : data["name"],
              "description" : data["description"]
            };
            Service responseService = await organizationRepo.updateService(finalData, service.id);
            emit(UpdateServiceSuccess(responseService, serviceIndex));
          }else{
            emit(UpdateServiceError("service image could not be updated,please try again"));
          }
        }


      }else{
        Service serviceResponse = await organizationRepo.updateService(data, service.id);
        emit(UpdateServiceSuccess(serviceResponse, serviceIndex));
      }
    }




    void deleteService(Service service, int serviceIndex) async{
      try{
        emit(DeleteingService());
        String deleteResponse = await organizationRepo.deleteService(service);
        if(deleteResponse == "service deleted successfully"){
          emit(DeleteServiceSuccess(serviceIndex));
        }else{
          emit(DeleteServiceError("service could not be deleted, please try again"));
        }
      }catch(e){
        emit(DeleteServiceError(e.toString()));
      }
    }






}