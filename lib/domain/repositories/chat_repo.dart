import 'package:degesh/data/models/message.dart';
import 'package:degesh/data/models/organization_chat.dart';
import 'package:degesh/data/models/staffUserChat.dart';

abstract class ChatRepo{
  Future<int> getUserUnreadChat(String userId);
  Future<int> getStaffUnreadUserChat(String staffId);
  Future<List<StaffUserChat>> getUserstaffChats(String userid);
  Future<List<StaffUserChat>> getStaffUserChats(String staffId);
  Future<String> getChatId(String uid,String staffId,String operator);
  Future<String>createChat(StaffUserChat data,Message message);
  Future<String>sendMessage(Message message);
  Future<String>sendStaffMessage(Message message);
  Future<String> getDirectorStaffChatId(String uid,String staffId,String operator);
  Future<String>createDirectorStaffChat(OrganizationChat data,Message message);
  Future<String>sendDirectorStaffMessage(Message message);
  


}