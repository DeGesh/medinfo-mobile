import 'package:degesh/data/models/message.dart';
import 'package:degesh/data/models/staffUserChat.dart';
import 'package:degesh/domain/repositories/chat_repo.dart';
import 'package:degesh/presentation/director/chats/userchat/states/staff_message_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StaffMessageBloc extends Cubit<StaffMessageStates>{
  final ChatRepo chatRepo;
  StaffMessageBloc({required this.chatRepo}) : super(StaffMessageInitial());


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