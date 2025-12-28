import 'package:degesh/data/models/message.dart';
import 'package:degesh/data/models/organization_chat.dart';
import 'package:degesh/data/models/staffUserChat.dart';
import 'package:degesh/domain/repositories/chat_repo.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';

class ChatRepoImp implements ChatRepo{
  CollectionReference userStaffChatCollection = FirebaseFirestore.instance.collection("staff_user_chat");
  CollectionReference userStaffChatMessageCollection = FirebaseFirestore.instance.collection("staff_user_chat_messages");
  CollectionReference directorStaffChatCollection = FirebaseFirestore.instance.collection("organization_chats");
  CollectionReference directorStaffChatMessageCollection = FirebaseFirestore.instance.collection("organization_chat_messages");


  @override
  Future<int> getUserUnreadChat(String userId) async{
    try{
      var unreadMessageData = await userStaffChatCollection.where("user",isEqualTo: userId).where("unread_messages",isGreaterThan: 0).get();
      int totalUnreadMessages =  unreadMessageData.size;
      return totalUnreadMessages;
    }catch(e){
      throw Exception(e.toString());
    }
  }


  @override
  Future<int> getStaffUnreadUserChat(String staffId) async {
    try{
      var unreadMessageData = await userStaffChatCollection.where("staff",isEqualTo: staffId).where("staff_unread_messages",isGreaterThan: 0).get();
      int totalUnreadMessages =  unreadMessageData.size;
      return totalUnreadMessages;
    }catch(e){
      throw Exception(e.toString());
    }
  }


  @override
  Future<List<StaffUserChat>> getStaffUserChats(String staffId) async{
   try{
      final chatSnapshot = await userStaffChatCollection.where("staff",isEqualTo: staffId).orderBy("date",descending: true).get();
      final List<StaffUserChat> chats = chatSnapshot.docs.map((doc) => StaffUserChat.fromJson(doc.data() as Map<String,dynamic>)).toList();
      return chats;
    }catch(e){
      throw Exception(e.toString());
    }
  }

  @override
  Future<List<StaffUserChat>> getUserstaffChats(String userid) async{
    try{
      final chatSnapshot = await userStaffChatCollection.where("user",isEqualTo: userid).orderBy("date",descending: true).get();
      final List<StaffUserChat> chats = chatSnapshot.docs.map((doc) => StaffUserChat.fromJson(doc.data() as Map<String,dynamic>)).toList();
      return chats;
    }catch(e){
      throw Exception(e.toString());
    }
  }



  @override
  Future<String> getChatId(String uid, String staffId,String operator) async{
   try{
    var chat = await userStaffChatCollection.where("staff",isEqualTo: staffId).where("user",isEqualTo:uid).get();
    if(chat.size > 0){
      var  chatId = chat.docs[0]["chat_id"];
      if(operator == "user"){
        await userStaffChatCollection.doc(chatId).update({
          "unread_messages" : 0
        });
      }else if(operator == "staff"){
          await userStaffChatCollection.doc(chatId).update({
          "staff_unread_messages" : 0
        });
      }
      return chatId;
   
    }else{
      return "no chat";
    }
   }catch(e){
    throw Exception(e.toString());
   }
  }



  @override
  Future<String> createChat(StaffUserChat data,Message message) async{
   try{
    await userStaffChatCollection.doc(data.id).set(data.toJson());
    await userStaffChatMessageCollection.doc(message.id).set(message.toJson());
    return "message sent successfully";
   }catch(e){
    throw Exception(e.toString());
   }
  }


  @override
  Future<String> sendMessage(Message message) async{
    try{
      var chat = await userStaffChatCollection.doc(message.chatId).get();
      var staffUserDetails = await FirebaseFirestore.instance.collection("users").doc(chat["staff"]).get();
         if(staffUserDetails["online_status"] == "offline"){
        await userStaffChatCollection.doc(message.chatId).update({
          "staff_unread_messages" : chat["staff_unread_messages"] + 1,
        });
      }
      if(message.messageType == "text"){
        await userStaffChatCollection.doc(message.chatId).update({
          "last_message" : message.messageContent
        });
      }
      await userStaffChatMessageCollection.doc(message.id).set(message.toJson());
      return "message sent successfully";
    }catch(e){
      throw Exception(e.toString());
    }
  }


   @override
  Future<String> sendStaffMessage(Message message) async{
    try{
      var chat = await userStaffChatCollection.doc(message.chatId).get();
      var userDetails = await FirebaseFirestore.instance.collection("users").doc(chat["user"]).get();
         if(userDetails["online_status"] == "offline"){
        await userStaffChatCollection.doc(message.chatId).update({
          "user_unread_messages" : chat["user_unread_messages"] + 1,
        });
      }
      if(message.messageType == "text"){
        await userStaffChatCollection.doc(message.chatId).update({
          "last_message" : message.messageContent
        });
      }
      await userStaffChatMessageCollection.doc(message.id).set(message.toJson());
      return "message sent successfully";
    }catch(e){
      throw Exception(e.toString());
    }
  }




  @override
  Future<String> getDirectorStaffChatId(String uid, String staffId,String operator) async{
    try{
    var chat = await directorStaffChatCollection.where("staff_id",isEqualTo: staffId).where("director_id",isEqualTo:uid).get();
    if(chat.size > 0){
      var  chatId = chat.docs[0]["chat_id"];
      if(operator == "director"){
        await directorStaffChatCollection.doc(chatId).update({
          "director_unread_messages" : 0
        });
      }else if(operator == "staff"){
          await directorStaffChatCollection.doc(chatId).update({
          "staff_unread_messages" : 0
        });
      }
      return chatId;
   
    }else{
      return "no chat";
    }
   }catch(e){
    throw Exception(e.toString());
   }
  }



  @override
  Future<String> createDirectorStaffChat(OrganizationChat data, Message message) async{
      try{
    await directorStaffChatCollection.doc(data.id).set(data.toJson());
    await directorStaffChatMessageCollection.doc(message.id).set(message.toJson());
    return "message sent successfully";
   }catch(e){
    throw Exception(e.toString());
   }
  }



  @override
  Future<String> sendDirectorStaffMessage(Message message) async{
     try{
      var chat = await directorStaffChatCollection.doc(message.chatId).get();
      var staffUserDetails = await FirebaseFirestore.instance.collection("users").doc(chat["staff_id"]).get();
         if(staffUserDetails["online_status"] == "offline"){
        await directorStaffChatCollection.doc(message.chatId).update({
          "staff_unread_messages" : chat["staff_unread_messages"] + 1,
        });
      }
      if(message.messageType == "text"){
        await directorStaffChatCollection.doc(message.chatId).update({
          "last_message" : message.messageContent
        });
      }
      await directorStaffChatMessageCollection.doc(message.id).set(message.toJson());
      return "message sent successfully";
    }catch(e){
      throw Exception(e.toString());
    }
  }





}