import 'package:degesh/data/models/feed.dart';

abstract class DirectorDashboardAppbarStates{}
class DirectorDashboardAppbarInitial extends DirectorDashboardAppbarStates{}
class GettingAppbarData extends DirectorDashboardAppbarStates{}
class GetAppbarDataError extends DirectorDashboardAppbarStates{
  final String message;
  GetAppbarDataError(this.message);
}

class GetAppbarDataSuccess extends DirectorDashboardAppbarStates{
  int pendingNotifications;
  int unrepliedMessages;
  List<Feed> recentFeeds;
  GetAppbarDataSuccess(this.pendingNotifications,this.recentFeeds,this.unrepliedMessages);
}
