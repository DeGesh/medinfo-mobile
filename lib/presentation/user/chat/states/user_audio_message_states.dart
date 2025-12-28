abstract class UserAudioMessageStates{}
class UserAudioMessageInitial extends UserAudioMessageStates{}
class SendingAudioMessage extends UserAudioMessageStates{}
class SendAudioMessageError extends UserAudioMessageStates{
  final String message;
  SendAudioMessageError(this.message);
}

class SendAudioMessageSuccess extends UserAudioMessageStates{
  final bool messageSent;
  final String chatId;
  SendAudioMessageSuccess(this.messageSent,this.chatId);
}