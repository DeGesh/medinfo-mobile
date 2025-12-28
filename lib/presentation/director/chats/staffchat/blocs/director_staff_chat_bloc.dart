
import 'package:degesh/domain/repositories/chat_repo.dart';
import 'package:degesh/presentation/director/chats/staffchat/states/director_staff_chat_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DirectorStaffChatBloc extends Cubit<DirectorStaffChatStates>{
  final ChatRepo chatRepo;
  DirectorStaffChatBloc({required this.chatRepo}) : super(DirectorStaffChatInitial());


  void getDirectorStaffChatDetails(String uid,String staffId,String operator) async{
    try{
      emit(GettingDirectorStaffChatDetails());
      final String chatId = await chatRepo.getDirectorStaffChatId(uid, staffId, operator);
      emit(GetDirectorStaffChatDetailsSuccess(chatId));
    }catch(e){

      emit(GetDirectorStaffChatDetailsError(e.toString()));
    }
  }


   updatedChatId(String chatId){
    try{
      emit(GetDirectorStaffChatDetailsSuccess(chatId));
    }catch(e){
      emit(GetDirectorStaffChatDetailsError(e.toString()));
    }
  }




}