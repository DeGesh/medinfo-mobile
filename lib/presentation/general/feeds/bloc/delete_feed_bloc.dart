import 'package:degesh/data/models/feed.dart';
import 'package:degesh/domain/repositories/feed_repo.dart';
import 'package:degesh/presentation/general/feeds/states.dart/delete_feed_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeleteFeedBloc extends Cubit<DeleteFeedStates>{
  final FeedRepo feedRepo;
  DeleteFeedBloc({required this.feedRepo}) : super(DeleteFeedInitial());


  void deleteFeed(Feed feed,int indexOfFeed) async{
    try{
      emit(DeletingFeed());
      String responseData = await feedRepo.deleteFeed(feed);
      if(responseData == "feed deleted successfully"){
        emit(DeleteFeedSuccess(indexOfFeed));
      }else{
        emit(DeleteFeedError("feed could not be deleted, please try again"));
      }
    }catch(e){
      emit(DeleteFeedError(e.toString()));
    }
  }
}