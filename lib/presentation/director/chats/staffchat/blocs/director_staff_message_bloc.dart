import 'package:degesh/data/models/message.dart';
import 'package:degesh/data/models/organization_chat.dart';
import 'package:degesh/domain/repositories/chat_repo.dart';
import 'package:degesh/presentation/director/chats/staffchat/states/director_staff_message_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DirectorStaffMessageBloc extends Cubit<DirectorStaffMessageStates>{
  final ChatRepo chatRepo;
  DirectorStaffMessageBloc({required this.chatRepo}) : super(DirectorStaffMessageInitial());


  void sendMessage({required bool newChat,OrganizationChat? chat, required Message message}) async{
    try{
      emit(SendingMessage());
      if(newChat == true){
        String response = await chatRepo.createDirectorStaffChat(chat!, message);
        if(response == "message sent successfully"){
          emit(SendMessageSuccess(true, chat.id));
        }else{
          emit(SendMessageError("message could not be sent"));
        }
      }else{
        String response = await chatRepo.sendDirectorStaffMessage(message);
        if(response == "message sent successfully"){
          emit(SendMessageSuccess(true, message.chatId));
        }else{
          emit(SendMessageError("message could not be sent"));
        }
      }
    }catch(e){
      emit(SendMessageError(e.toString()));
    }
  }
}