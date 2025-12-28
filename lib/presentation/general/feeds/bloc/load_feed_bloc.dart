import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/feed.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/domain/repositories/feed_repo.dart';
import 'package:degesh/presentation/general/feeds/states.dart/load_feed_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoadFeedBloc extends Cubit<LoadFeedStates>{
  final FeedRepo feedRepo;
   final AppUserRepo appUserRepo;
  LoadFeedBloc({required this.feedRepo,required this.appUserRepo}) : super(LoadFeedInitial());

  void loadFeed(Feed feed,int indexOfFeed) async{
 try{
  emit(LoadingFeed());
  Feed displayFeed = await feedRepo.updateFeedViews(feed);
  AppUser? author = await appUserRepo.getUserById(feed.userId);
  emit(LoadFeedSuccess(displayFeed, author!,indexOfFeed));
 }catch(e){
  emit(LoadFeedError(e.toString()));
 }
}
}