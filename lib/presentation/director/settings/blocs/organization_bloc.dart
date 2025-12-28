import 'dart:io';

import 'package:degesh/data/models/organization.dart';
import 'package:degesh/domain/repositories/organization_repo.dart';
import 'package:degesh/domain/repositories/storage_repo.dart';
import 'package:degesh/presentation/director/settings/states/organization_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrganizationBloc extends Cubit<OrganizationStates>{
  final OrganizationRepo organizationRepo;
  final StorageRepo storageRepo;
  OrganizationBloc({required this.organizationRepo,required this.storageRepo}) : super(OrganizationInitial());


  void createOrganization({required File license,required File logo,required Organization organization,required String position,String? fileName}) async{
    try{
      emit(CreatingOrganization());
      if(organization.licenseType == "Image"){
        Map<String,dynamic> responseData = await storageRepo.uploadImage(license, "images");
        if(responseData["status"] == true){
          String licenseUrl = responseData["imageurl"];
          Map<String,dynamic> responseData2 = await storageRepo.uploadImage(logo, "images");
          if(responseData2["status"] == true){
           String logoUrl = responseData2["imageurl"];
           Organization finalOrganization = organization.copyWith(newLicense: licenseUrl,newLogo: logoUrl);
           Organization createOrganizationResponse = await organizationRepo.createOrganization(finalOrganization);
           emit(CreateOrganizationSuccess(createOrganizationResponse));
          }else{
            emit(CreateOrganizationError("your organization logo could not be uploaded, please try again later"));
          }
        }else{
          emit(CreateOrganizationError("your organization licence upload could not be processed, please try again later"));
        }
      }else if(organization.licenseType == "Document"){
        Map<String,dynamic> responseData = await storageRepo.uploadDocument(fileName!, license);
        if(responseData["status"] == true){
          String documentUrl = responseData["documenturl"];
          Map<String,dynamic> responseData2 = await storageRepo.uploadImage(logo, "images");
          if(responseData2["status"] == true){
            String logoUrl = responseData2["imageurl"];
            Organization finalOrganization = organization.copyWith(newLicense: documentUrl,newLogo: logoUrl);
            Organization createOrganizationResponse = await organizationRepo.createOrganization(finalOrganization);
            emit(CreateOrganizationSuccess(createOrganizationResponse));
          }else{
            emit(CreateOrganizationError("your organization logo could not be processed, please try again later"));
          }
        }else{
          emit(CreateOrganizationError("Your organization license could not be processed, please try again later"));
        }
      }



    }catch(e){
      emit(CreateOrganizationError(e.toString()));
    }
  }


  
  void updateOrganizationProfile({File? logo,String? oldLogo,required String organizationId,required Map<String,dynamic> data}) async{
     try{
      emit(UpdatingOrganization());
        if(logo != null){
      Map<String,dynamic> responseData = await storageRepo.updateImage(logo, oldLogo!);
      if(responseData["status"] == true){
        String imageUrl = responseData["imageurl"];
        Organization updateResponse = await organizationRepo.updateOrganization(data, imageUrl, organizationId);
        emit(UpdateOrganizationSuccess(updateResponse));
      }else{
        emit(UpdateOrganizationError("organization profile could not be updated, please try again later"));
      }
     }else{
      Organization updateResponse = await organizationRepo.updateOrganization(data,null, organizationId);
      emit(UpdateOrganizationSuccess(updateResponse));
     }
     }catch(e){
      emit(UpdateOrganizationError(e.toString()));
     }
  }


  void updateOrganizationLicense({required Organization organization,required String licenseType,required File license}) async{
     try{
      emit(UpdatingLicense());
        if(licenseType == "Image"){
      Map<String,dynamic> responseData = await storageRepo.updateImage(license, organization.license);
      if(responseData["status"] == true){
        String imageUrl = responseData["imageurl"];
        var data = {"licenseType" : "Image","license" : imageUrl,"organizationId" : organization.id};
        Organization licenseUpdateResponse = await organizationRepo.updateLicense(data);
        emit(UpdateLicenseSuccess(licenseUpdateResponse));
      }else{
        emit(UpdateLicenseError("license could not be updated, please try again later"));
      }
    }else if(licenseType == "Document"){
      Map<String,dynamic> responseData = await storageRepo.updateDocument(license, organization.license);
      if(responseData["status"] == true){
         String documentUrl = responseData["documenturl"];
        var data = {"licenseType" : "Document","license" : documentUrl,"organizationId" : organization.id};
           Organization licenseUpdateResponse = await organizationRepo.updateLicense(data);
        emit(UpdateLicenseSuccess(licenseUpdateResponse));
      }else{
         emit(UpdateLicenseError("license could not be updated, please try again later"));
      }
    }
     }catch(e){
      emit(UpdateLicenseError(e.toString()));
     }
  }




}