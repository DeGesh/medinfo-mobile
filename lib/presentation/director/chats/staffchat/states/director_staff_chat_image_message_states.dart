abstract class DirectorStaffChatImageMessageStates{}
class DirectorStaffChatImageMessageInitial extends DirectorStaffChatImageMessageStates{}
class SendingImageMessage extends DirectorStaffChatImageMessageStates{}
class SendImageMessageError extends DirectorStaffChatImageMessageStates{
  final String message;
  SendImageMessageError(this.message);
}

class SendImageMessageSuccess extends DirectorStaffChatImageMessageStates{
final String chatId;
final bool messaageSent;
SendImageMessageSuccess(this.chatId,this.messaageSent);
}