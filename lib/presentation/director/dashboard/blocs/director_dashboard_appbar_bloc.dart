import 'package:degesh/data/models/feed.dart';
import 'package:degesh/domain/repositories/chat_repo.dart';
import 'package:degesh/domain/repositories/feed_repo.dart';
import 'package:degesh/domain/repositories/notification_repo.dart';
import 'package:degesh/presentation/director/dashboard/states/director_dashboard_appbar_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DirectorDashboardAppbarBloc extends Cubit<DirectorDashboardAppbarStates>{
  final FeedRepo feedRepo;
  final ChatRepo chatRepo;
  final NotificationRepo notificationRepo;
  DirectorDashboardAppbarBloc({required this.chatRepo,required this.feedRepo,required this.notificationRepo}) : super(DirectorDashboardAppbarInitial());


  void getAppBarData(String directorId) async{
    try{
      emit(GettingAppbarData());
      List<Feed> feeds = await feedRepo.getFeeds(5);
      int pendingNotifications = await notificationRepo.getDirectorPendingNotifications(directorId);
      int unrepliedMessages = await chatRepo.getStaffUnreadUserChat(directorId);
      emit(GetAppbarDataSuccess(pendingNotifications, feeds, unrepliedMessages));
      
    }catch(e){
      emit(GetAppbarDataError(e.toString()));
    }
  }
}