import 'package:degesh/data/models/director_notification.dart';
import 'package:degesh/data/models/user_notification.dart';

abstract class NotificationRepo{

  Future<int> getUserPendingNotifications(String userId);
  Future<List<UserNotification>> getUserNotifications(String userId);
  Future<int>getDirectorPendingNotifications(String directorId);
  Future<List<DirectorNotification>> getDirectorNotifications(String directorId);
}