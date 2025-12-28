import 'package:flutter/material.dart';

class StaffNotification{
  String id;
  String bookingId;
  String message;
  String notificationType;
  String staffId;
  String status;

  StaffNotification({required this.id,required this.bookingId,required this.message,required this.notificationType,required this.staffId,required this.status});

  Map<String,dynamic> toJson(){
    return {
      "notification_id" :  id,
      "booking_id" : bookingId,
      "message" : message,
      "notification_type" : notificationType,
      "staff_id" : staffId,
      "status" : status
    };
  }

  factory StaffNotification.fromJson(Map<String,dynamic> json){
    return StaffNotification(id: json["notification_id"], bookingId: json["booking_id"], message: json["message"], notificationType: json["notification_type"], staffId: json["staff_id"], status: json["status"]);
  }
}