import 'dart:io';

import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/domain/repositories/storage_repo.dart';
import 'package:degesh/presentation/auth/bloc/signup_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupBloc extends Cubit<SignupStates>{
  AppUserRepo signupRepo;
  StorageRepo storageRepo;
  SignupBloc({required this.signupRepo,required this.storageRepo}) : super(SignupInitial());


  void createAccount(Map user) async{
    try{
      emit(SigningUp());
      var responsedata = await signupRepo.signupUser(user);
      if(responsedata["status"] == true){
        emit(SignupSuccess(responsedata["uid"],user["password"]));
      }else{
        emit(SignupError(responsedata["message"]));
      }
    }catch(e){
      emit(SignupError(e.toString()));
    }
  }


  void updateTerms(String uid,String password) async{
    try{
      emit(UpdatingTerm());
      var responseMessage = await signupRepo.updateTerms(uid);
      if(responseMessage == "terms updated successfully"){
        emit(UpdatingTermSuccess(uid,password));
      }else{
        emit(UpdatingTermError(responseMessage!));
      }
    }catch(e){
      emit(UpdatingTermError(e.toString()));
    }
  }



  void updateImage(Map userData,File image,String uid) async{
    try{
      emit(UpdatingImage());
      var imageUploadResponse = await storageRepo.uploadImage(image, "images");
      if(imageUploadResponse["status"] == true){
        Map newUserData = {"age" : userData["age"],"address" : userData["address"],"gender": userData["gender"], "image" : imageUploadResponse["imageurl"]};
        var updateImageresponse = await signupRepo.updateImage(newUserData, uid);
        if(updateImageresponse == "update successful"){
          AppUser? user = await signupRepo.getUserById(uid);
         Map<String,dynamic>? responseData = await signupRepo.loginUser(user!.phone, userData["password"]);
          if(responseData!["status"] == true){
            emit(UpdatingImageSuccess(user));
          }
        }

      }else{
        emit(UpdatingImageError(imageUploadResponse["message"]));
      }
    }catch(e){
      emit(UpdatingImageError(e.toString()));
    }
  }


  void skipImageUpload(String uid,String password) async{
       try{
        emit(SkippingImage());
         AppUser? user = await signupRepo.getUserById(uid);
          Map<String,dynamic>? responseData = await signupRepo.loginUser(user!.phone,password);
          if(responseData!["status"] == true){
            emit(SkippingImageSuccess(user));
          }
       }catch(e){
        emit(SkippingImageError(e.toString()));
       }
  }





}