abstract class DirectorStaffChatAudioMessageStates{}
class DirectorStaffChatAudioMessageStatesAudioMessageInitial extends DirectorStaffChatAudioMessageStates{}
class SendingAudioMessage extends DirectorStaffChatAudioMessageStates{}
class SendAudioMessageError extends DirectorStaffChatAudioMessageStates{
  final String message;
  SendAudioMessageError(this.message);
}

class SendAudioMessageSuccess extends DirectorStaffChatAudioMessageStates{
  final bool messageSent;
  final String chatId;
  SendAudioMessageSuccess(this.messageSent,this.chatId);
}