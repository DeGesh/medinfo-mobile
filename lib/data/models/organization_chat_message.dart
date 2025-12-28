class OrganizationChatMessage{
  String id;
  String chatId;
  int created;
  String messageContent;
  String messageType;
  String reciever;
  String sender;
  String status;

  OrganizationChatMessage({required this.id,required this.chatId,required this.created,required this.messageContent,required this.messageType,required this.reciever,required this.sender,required this.status});

  Map<String,dynamic> toJson(){
    return {
      "message_id" : id,
      "chat_id" : chatId,
      "created" : created,
      "message_content" :messageContent,
      "message_type" : messageType,
      "reciever" : reciever,
      "sender" : sender,
      "status" :status,
    };
  }

  factory OrganizationChatMessage.fromJson(Map<String,dynamic> json){
    return OrganizationChatMessage(id: json["message_id"], chatId: json["chat_id"], created: json["created"], messageContent: json["message_content"], messageType: json["message_type"], reciever: json["reciever"], sender: json["sender"], status: json["status"]);
  }


  OrganizationChatMessage copyWith({String? messageContent}){
    return OrganizationChatMessage(id: id, chatId: chatId, created: created, messageContent: messageContent ?? this.messageContent, messageType: messageType, reciever: reciever, sender: sender, status: status);
  }




  
}