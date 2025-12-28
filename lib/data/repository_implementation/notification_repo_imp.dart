import 'package:degesh/data/models/director_notification.dart';
import 'package:degesh/data/models/user_notification.dart';
import 'package:degesh/domain/repositories/notification_repo.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';

class NotificationRepoImp implements NotificationRepo{

   CollectionReference userNotificationReference = FirebaseFirestore.instance.collection("user_notifications");
   CollectionReference directorNotifications = FirebaseFirestore.instance.collection("director_notifications");

  @override
  Future<int> getUserPendingNotifications(String userId) async{
   try{
     var pendingNotifications = await userNotificationReference.where("user_id",isEqualTo: userId).where("status",isEqualTo: "pending").get();
     return pendingNotifications.size;
   }catch(e){
    throw Exception(e.toString());
   }
  }


  @override
  Future<List<UserNotification>> getUserNotifications(String userId)  async{
    try{
      final  notificationSnapshot = await userNotificationReference.where("user_id",isEqualTo: userId).orderBy("notification_id",descending:true).get();
      final  List<UserNotification> notifications = notificationSnapshot.docs.map((doc) => UserNotification.fromJson(doc.data() as Map<String,dynamic>)).toList();
      return notifications;
    }catch(e){
      throw Exception(e.toString());
    }
  }



  @override
  Future<int> getDirectorPendingNotifications(String directorId) async{
  try{
    final notificationsSnapshot = await directorNotifications.where("director_id",isEqualTo: directorId).where("status",isEqualTo: "pending").get();
    return notificationsSnapshot.size;
  }catch(e){
    throw Exception(e.toString());
  }
  }



  @override
  Future<List<DirectorNotification>> getDirectorNotifications(String directorId) async{
    try{
      final notificationSnapshots = await directorNotifications.where("director_id",isEqualTo: directorId).orderBy("date",descending: true).get();
      final List<DirectorNotification> notifications = notificationSnapshots.docs.map((doc) => DirectorNotification.fromJson(doc.data() as Map<String,dynamic>)).toList();
      return notifications;
    }catch(e){
      throw Exception(e.toString());
    }
  }

}