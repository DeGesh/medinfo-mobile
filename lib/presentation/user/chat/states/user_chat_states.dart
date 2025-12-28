abstract class UserChatStates{}
class UserChatInitial extends UserChatStates{}
class GettingChatId extends UserChatStates{}
class GetChatIdError extends UserChatStates{
  final String message;
  GetChatIdError(this.message);
}

class GetChatIdSuccess extends UserChatStates{
  final String chatId;
  GetChatIdSuccess(this.chatId);
}