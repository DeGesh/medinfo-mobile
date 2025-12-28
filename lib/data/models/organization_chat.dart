class OrganizationChat{
  String id;
  int date;
  String directorId;
  int directorUnreadMessages;
  String lastMessage;
  String staffId;
  int staffUnreadMessages;

  OrganizationChat({required this.id,required this.date,required this.directorId,required this.directorUnreadMessages,required this.lastMessage,required this.staffId,required this.staffUnreadMessages});

  Map<String,dynamic> toJson(){
    return {
      "chat_id" : id,
      "date" : date,
      "director_id" : directorId,
      "director_unread_messages" : directorUnreadMessages,
      "last_message" : lastMessage,
      "staff_id" : staffId,
      "staff_unread_messages" : staffUnreadMessages
    };
  }


  factory OrganizationChat.fromJson(Map<String,dynamic> json){
    return OrganizationChat(id: json["chat_id"], date: json["date"], directorId: json["director_id"], directorUnreadMessages: json["director_unread_messages"], lastMessage: json["last_message"], staffId: json["staff_id"],staffUnreadMessages: json["staff_unread_messages"]);
  }
}