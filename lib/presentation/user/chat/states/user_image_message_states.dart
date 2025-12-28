abstract class UserImageMessageStates{}
class UserImageMessageInitial extends UserImageMessageStates{}
class SendingImageMessage extends UserImageMessageStates{}
class SendImageMessageError extends UserImageMessageStates{
  final String message;
  SendImageMessageError(this.message);
}

class SendImageMessageSuccess extends UserImageMessageStates{
final String chatId;
final bool messaageSent;
SendImageMessageSuccess(this.chatId,this.messaageSent);
}