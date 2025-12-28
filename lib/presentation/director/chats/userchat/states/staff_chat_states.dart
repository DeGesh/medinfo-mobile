abstract class StaffChatStates{}
class StaffChatInitial extends StaffChatStates{}
class GettingChatId extends StaffChatStates{}
class GetChatIdError extends StaffChatStates{
  final String message;
  GetChatIdError(this.message);
}

class GetChatIdSuccess extends StaffChatStates{
  final String chatId;
  GetChatIdSuccess(this.chatId);
}