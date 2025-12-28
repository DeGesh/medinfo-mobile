import 'package:degesh/data/models/staffUserChat.dart';

abstract class StaffChatsStates{}
class StaffChatsInitial extends StaffChatsStates{}
class GettingStaffChats extends StaffChatsStates{}
class GetStaffChatsError extends StaffChatsStates{
  final String message;
  GetStaffChatsError(this.message);
}

class GetStaffChatsSuccess extends StaffChatsStates{
  final List<StaffUserChat> chats;
  GetStaffChatsSuccess(this.chats);
}