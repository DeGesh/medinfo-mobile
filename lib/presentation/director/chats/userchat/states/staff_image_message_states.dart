abstract class StaffImageMessageStates{}
class StaffImageMessageInitial extends StaffImageMessageStates{}
class SendingImageMessage extends StaffImageMessageStates{}
class SendImageMessageError extends StaffImageMessageStates{
  final String message;
  SendImageMessageError(this.message);
}

class SendImageMessageSuccess extends StaffImageMessageStates{
final String chatId;
final bool messaageSent;
SendImageMessageSuccess(this.chatId,this.messaageSent);
}