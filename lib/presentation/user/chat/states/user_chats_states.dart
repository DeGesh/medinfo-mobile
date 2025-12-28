import 'package:degesh/data/models/staffUserChat.dart';

abstract class UserChatsStates{}
class UserChatsInitial extends UserChatsStates{}
class GettingUserChats extends UserChatsStates{}
class GetUserChatsError extends UserChatsStates{
  final String message;
  GetUserChatsError(this.message);
}

class GetUserChatsSuccess extends UserChatsStates{
  final List<StaffUserChat> chats;
  GetUserChatsSuccess(this.chats);
}