import 'package:degesh/domain/repositories/chat_repo.dart';
import 'package:degesh/presentation/director/chats/userchat/states/staff_chat_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StaffChatBloc extends Cubit<StaffChatStates>{
  final ChatRepo chatRepo;
  StaffChatBloc({required this.chatRepo}) : super(StaffChatInitial());

  void getChatId(String uid,String staffId,String operator) async{
    try{
      emit(GettingChatId());
      String chatId = await chatRepo.getChatId(uid, staffId,operator);
      emit(GetChatIdSuccess(chatId));
    }catch(e){
      emit(GetChatIdError(e.toString()));
    }
  }


  updatedChatId(String chatId){
    try{
      emit(GetChatIdSuccess(chatId));
    }catch(e){
      emit(GetChatIdError(e.toString()));
    }
  }
}