import 'dart:io';

import 'package:degesh/data/models/message.dart';
import 'package:degesh/data/models/organization_chat.dart';
import 'package:degesh/domain/repositories/chat_repo.dart';
import 'package:degesh/domain/repositories/storage_repo.dart';
import 'package:degesh/presentation/director/chats/staffchat/states/director_staff_chat_audio_message_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DirectorStaffChatAudioMessageBloc extends Cubit<DirectorStaffChatAudioMessageStates>{
  final ChatRepo chatRepo;
  final StorageRepo storageRepo;
  DirectorStaffChatAudioMessageBloc({required this.chatRepo,required this.storageRepo}) : super(DirectorStaffChatAudioMessageStatesAudioMessageInitial());


  void sendAudioMessage({required bool newChat,OrganizationChat? chat,required File audio,required Message message}) async{
     try{
      emit(SendingAudioMessage());
      Map<String,dynamic> responseData = await storageRepo.uploadAudio(audio);
      if(responseData["status"] == true){
        Message finalMessage = message.copyWith(content: responseData["audiourl"]);
        if(newChat == true){
        String responseMessage = await chatRepo.createDirectorStaffChat(chat!, finalMessage);
        if(responseMessage == "message sent successfully"){
          emit(SendAudioMessageSuccess(true, chat.id));
        }else{
          emit(SendAudioMessageError("message could not be sent"));
        }
        }else{
          String responseMessage = await chatRepo.sendDirectorStaffMessage(finalMessage);
           if(responseMessage == "message sent successfully"){
          emit(SendAudioMessageSuccess(true, finalMessage.chatId));
        }else{
          emit(SendAudioMessageError("message could not be sent"));
        }
        }
      }else{
        emit(SendAudioMessageError("message could not be sent"));
      }
     }catch(e){
      emit(SendAudioMessageError(e.toString()));
     }
  }
}