class Message{
  String id;
  String chatId;
  int created;
  String messageContent;
  String messageType;
  String sender;

  Message({required this.id,required this.chatId,required this.created,required this.messageContent,required this.messageType,required this.sender});

  
  Map<String,dynamic> toJson(){
    return {
      "id" : id,
      "chat_id" : chatId,
      "created" : created,
      "message_content" : messageContent,
      "message_type" : messageType,
      "sender" : sender
    };
  }


  factory Message.fromJson(Map<String,dynamic> json){
    return Message(id : json["id"],chatId: json["chat_id"],created:json["created"],messageContent: json["message_content"],messageType: json["message_type"],sender:json["sender"]);
  }


 Message copyWith({String? content}){
  return Message(id: id, chatId: chatId, created: created, messageContent: content ?? this.messageContent, messageType: messageType, sender: sender);
 }





}