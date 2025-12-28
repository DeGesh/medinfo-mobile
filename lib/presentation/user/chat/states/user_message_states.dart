abstract class UserMessageStates{}
class UserMessageInitial extends UserMessageStates{}
class SendingMessage extends UserMessageStates{}
class SendMessageError extends UserMessageStates{
  final String message;
  SendMessageError(this.message);
}
class SendMessageSuccess extends UserMessageStates{
  bool messageSent;
  String chatId;
  SendMessageSuccess(this.messageSent,this.chatId);
}