class StaffUserChat{
  String id;
  int date;
  String lastMessage;
  String staff;
  int unreadMessages;
  int staffUnreadMessages;
  String user;
  StaffUserChat({required this.id,required this.date,required this.lastMessage,required this.staff,required this.unreadMessages, required this.user,required this.staffUnreadMessages});

   
   Map<String,dynamic> toJson(){
    return {
      "chat_id" : id,
      "date" : date,
      "last_message" : lastMessage,
      "staff" : staff,
      "unread_messages" : unreadMessages,
      "staff_unread_messages" : staffUnreadMessages,
      "user" : user
    };
   }


   factory StaffUserChat.fromJson(Map<String,dynamic>json){
    return StaffUserChat(id: json["chat_id"], date: json["date"], lastMessage: json["last_message"], staff: json["staff"],unreadMessages: json["unread_messages"], user: json["user"],staffUnreadMessages: json["staff_unread_messages"]);
   }



  


}