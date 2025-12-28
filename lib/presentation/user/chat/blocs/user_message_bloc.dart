import 'package:degesh/data/models/message.dart';
import 'package:degesh/data/models/staffUserChat.dart';
import 'package:degesh/domain/repositories/chat_repo.dart';
import 'package:degesh/presentation/user/chat/states/user_message_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserMessageBloc extends Cubit<UserMessageStates>{
  final ChatRepo chatRepo;
  UserMessageBloc({required this.chatRepo}) : super(UserMessageInitial());


  void sendMessage({required bool newChat,StaffUserChat? chat, required Message message}) async{
    try{
      emit(SendingMessage());
      if(newChat == true){
        String response = await chatRepo.createChat(chat!, message);
        if(response == "message sent successfully"){
          emit(SendMessageSuccess(true, chat.id));
        }else{
          emit(SendMessageError("message could not be sent"));
        }
      }else{
        String response = await chatRepo.sendMessage(message);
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