import 'dart:io';

import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/domain/repositories/storage_repo.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/general/profile/bloc/profile_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileBloc extends Cubit<ProfileStates>{
  final StorageRepo storageRepo;
  final AppUserRepo appUserRepo;
  ProfileBloc({required this.storageRepo,required this.appUserRepo}) : super(ProfileInitial());



  void updateProfile({File? image,required Map user,required String oldImage}) async{
    
      emit(UpdatingProfile());
      if(image != null){
        if(oldImage == "no image"){
          Map<String,dynamic> uploadImage = await storageRepo.uploadImage(image, "users");
          if(uploadImage["status"] == true){
          AppUser? newUser = await appUserRepo.updateUser(user, uploadImage["imageurl"]);
         AuthBloc authbloc = AuthBloc(authRepo: appUserRepo);
        authbloc.updateAuth(newUser!);
        emit(ProfileUpdated(newUser));
          }else{
            emit(UpdatingProfileError("image could not be updated please try again"));
          }
        }else{
        Map<String,dynamic> updateImage = await storageRepo.updateImage(image, oldImage);
       if(updateImage['status'] == true){
        AppUser? newUser = await appUserRepo.updateUser(user, updateImage["imageurl"]);
         AuthBloc authbloc = AuthBloc(authRepo: appUserRepo);
        authbloc.updateAuth(newUser!);
          emit(ProfileUpdated(newUser));
       }else{
         emit(UpdatingProfileError("image could not be updated please try again"));
       }
        }
      }else{
        AppUser? newUser = await appUserRepo.updateUser(user,null);
         AuthBloc authbloc = AuthBloc(authRepo: appUserRepo);
        authbloc.updateAuth(newUser!);
          emit(ProfileUpdated(newUser));

      }
   
  }
}


