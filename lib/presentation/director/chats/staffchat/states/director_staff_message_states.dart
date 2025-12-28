abstract class DirectorStaffMessageStates{}
class DirectorStaffMessageInitial extends DirectorStaffMessageStates{}
class SendingMessage extends DirectorStaffMessageStates{}
class SendMessageError extends DirectorStaffMessageStates{
  final String message;
  SendMessageError(this.message);
}
class SendMessageSuccess extends DirectorStaffMessageStates{
  bool messageSent;
  String chatId;
  SendMessageSuccess(this.messageSent,this.chatId);
}