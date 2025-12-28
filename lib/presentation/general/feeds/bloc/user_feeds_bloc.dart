import 'package:degesh/data/models/feed.dart';
import 'package:degesh/domain/repositories/feed_repo.dart';
import 'package:degesh/presentation/general/feeds/states.dart/user_feeds_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserFeedsBloc extends Cubit<UserFeedsStates>{
  final FeedRepo feedRepo;
  UserFeedsBloc({required this.feedRepo}) : super(UserFeedsInitial());

  void getUserFeeds(String uid,String? feedId) async{
    try{
      emit(GettingUserFeeds());
      List<Feed> feeds = await feedRepo.getFeedsByUser(uid,feedId);
      emit(GetUserFeedsSuccess(feeds));
    }catch(e){
      emit(GetUserFeedsError(e.toString()));
    }
  }
}