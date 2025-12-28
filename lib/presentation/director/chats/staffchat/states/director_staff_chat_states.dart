import 'package:degesh/data/models/app_user.dart';

abstract class DirectorStaffChatStates{}

class DirectorStaffChatInitial extends DirectorStaffChatStates{}
class GettingDirectorStaffChatDetails extends DirectorStaffChatStates{}
class GetDirectorStaffChatDetailsError extends DirectorStaffChatStates{
  final String message;
  GetDirectorStaffChatDetailsError(this.message);
}

class GetDirectorStaffChatDetailsSuccess extends DirectorStaffChatStates{
  final String chatId;
  GetDirectorStaffChatDetailsSuccess(this.chatId);
}