import 'package:degesh/data/models/staffUserChat.dart';
import 'package:degesh/domain/repositories/chat_repo.dart';
import 'package:degesh/presentation/user/chat/states/user_chats_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserChatsBloc extends Cubit<UserChatsStates>{
  final ChatRepo chatRepo;
  UserChatsBloc({required this.chatRepo}) : super(UserChatsInitial());
  List<StaffUserChat> chats = [];


  void getUserChats(String uid) async{
    try{
      emit(GettingUserChats());
      List<StaffUserChat> userStaffChats = await chatRepo.getUserstaffChats(uid);
      chats = userStaffChats;
      emit(GetUserChatsSuccess(chats));
    }catch(e){
      emit(GetUserChatsError(e.toString()));
    }
  }
}