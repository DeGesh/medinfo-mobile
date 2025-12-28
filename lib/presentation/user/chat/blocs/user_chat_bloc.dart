import 'package:degesh/domain/repositories/chat_repo.dart';
import 'package:degesh/presentation/user/chat/states/user_chat_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserChatBloc extends Cubit<UserChatStates>{
  final ChatRepo chatRepo;
  UserChatBloc({required this.chatRepo}) : super(UserChatInitial());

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