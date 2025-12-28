import 'package:degesh/data/models/staffUserChat.dart';
import 'package:degesh/domain/repositories/chat_repo.dart';
import 'package:degesh/presentation/director/chats/userchat/states/staff_chats_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StaffChatsBloc extends Cubit<StaffChatsStates>{
  final ChatRepo chatRepo;
  StaffChatsBloc({required this.chatRepo}) : super(StaffChatsInitial());
  List<StaffUserChat> chats = [];


  void getStaffChats(String uid) async{
    try{
      emit(GettingStaffChats());
      List<StaffUserChat> staffUserChats = await chatRepo.getStaffUserChats(uid);
      chats = staffUserChats;
      emit(GetStaffChatsSuccess(chats));
    }catch(e){
      emit(GetStaffChatsError(e.toString()));
    }
  }
}