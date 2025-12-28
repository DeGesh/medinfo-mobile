abstract class StaffAudioMessageStates{}
class StaffAudioMessageInitial extends StaffAudioMessageStates{}
class SendingAudioMessage extends StaffAudioMessageStates{}
class SendAudioMessageError extends StaffAudioMessageStates{
  final String message;
  SendAudioMessageError(this.message);
}

class SendAudioMessageSuccess extends StaffAudioMessageStates{
  final bool messageSent;
  final String chatId;
  SendAudioMessageSuccess(this.messageSent,this.chatId);
}