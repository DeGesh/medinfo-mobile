import 'dart:io';

import 'package:degesh/data/models/message.dart';
import 'package:degesh/data/models/staffUserChat.dart';
import 'package:degesh/domain/repositories/chat_repo.dart';
import 'package:degesh/domain/repositories/storage_repo.dart';
import 'package:degesh/presentation/user/chat/states/user_image_message_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserImageMessageBloc extends Cubit<UserImageMessageStates>{
  final ChatRepo chatRepo;
  final StorageRepo storageRepo;
  UserImageMessageBloc({required this.chatRepo,required this.storageRepo}) : super(UserImageMessageInitial());


  void sendMessage({required bool newChat,StaffUserChat? chat,required Message message,required File image}) async{
    try{
      emit(SendingImageMessage());
      Map<String,dynamic> responseData = await storageRepo.uploadImage(image, "images");
      if(responseData["status"] == true){
        String imageUrl = responseData["imageurl"];
        final Message finalMessage = message.copyWith(content: imageUrl);
         if(newChat == true){
          String responseMessage = await chatRepo.createChat(chat!, finalMessage);
          if(responseMessage == "message sent successfully"){
            emit(SendImageMessageSuccess(chat.id,true));
          }else{
            emit(SendImageMessageError("message could not be sent"));
          }
         }else{
          String responseMessage = await chatRepo.sendMessage(finalMessage);
          if(responseMessage == "message sent successfully"){
            emit(SendImageMessageSuccess(chat!.id, true));
          }else{
            emit(SendImageMessageError("message couldd not be sent"));
          }
         }
      }else{
        emit(SendImageMessageError("message could not be sent"));
      }

     
    }catch(e){
      emit(SendImageMessageError(e.toString()));
    }
  }
}