abstract class StaffMessageStates{}
class StaffMessageInitial extends StaffMessageStates{}
class SendingMessage extends StaffMessageStates{}
class SendMessageError extends StaffMessageStates{
  final String message;
  SendMessageError(this.message);
}
class SendMessageSuccess extends StaffMessageStates{
  bool messageSent;
  String chatId;
  SendMessageSuccess(this.messageSent,this.chatId);
}