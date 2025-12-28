
class AdminNotification{
  String content;
  String notificationId;
  String notificationType;
  String status;
  String transactionId;
  String user;
  String userId;
  AdminNotification({required this.content,required this.notificationId,required this.notificationType,required this.status,required this.transactionId,required this.user,required this.userId});


  
   Map<String,dynamic> toJson(){
    return {
      "content" : content,"notification_id" : notificationId,"notification_type" : notificationType,"status" : status,"transaction_id" : transactionId,"user" : user,"user_id" : userId
    };
   }


   factory AdminNotification.froJson(Map<String,dynamic> json){
    return AdminNotification(content: json["content"], notificationId: json["notification_id"], notificationType: json["notification_type"], 
    status: json["status"], transactionId: json["transaction_id"], user: json["user"], userId: json["user_id"]);
   }



}