class UserNotification{
  String id;
  String bookingId;
  String message;
  String notificationType;
  String status;
  String userId;

  UserNotification({required this.id,required this.bookingId,required this.message,required this.notificationType,required this.status,required this.userId});
  Map<String,dynamic> toJson(){
    return {
      "notification_id" : id,
      "booking_id" : bookingId,
      "message" : message,
      "notification_type" : notificationType,
      "status" : status,
      "user_id" : userId,
    };
  }

  factory UserNotification.fromJson(Map<String,dynamic> json){
    return UserNotification(id: json["notification_id"], bookingId: json["booking_id"], message: json["message"], notificationType: json["notification_type"], status: json["status"], userId: json["user_id"]);
  }
}