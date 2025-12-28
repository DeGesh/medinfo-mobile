import 'dart:io';
import 'package:degesh/data/models/feed.dart';
import 'package:degesh/domain/repositories/feed_repo.dart';
import 'package:degesh/domain/repositories/storage_repo.dart';
import 'package:degesh/presentation/general/feeds/states.dart/feed_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FeedBloc extends Cubit<FeedStates>{
  final FeedRepo feedRepo;
  final StorageRepo storageRepo;

  FeedBloc({required this.feedRepo,required this.storageRepo}) : super(FeedInitial());

  List<Feed> feeds = [];



  void getFeeds() async{
    try{
      emit(GettingFeeds());
     List<Feed> feedsData = await feedRepo.getFeeds(100);
     feeds = feedsData;
     emit(GetFeedSuccess(feeds));
    }catch(e){
      emit(GetFeedError(e.toString()));
    }
  }

  createFeed(File? image,Feed feed) async{
    try{
      emit(CreatingFeed());
       if(image != null){
      Map<String,dynamic> uploadResponse = await storageRepo.uploadImage(image, "images");
      if(uploadResponse["status"] == true){
        Feed finalFeed = feed.copyWith(image:uploadResponse["imageurl"]);
        Feed feedPost = await feedRepo.createFeed(finalFeed);
        emit(CreateFeedSuccess(feedPost));
      }

    }else{
      Feed responseData = await feedRepo.createFeed(feed);
      emit(CreateFeedSuccess(responseData));
    }
    }catch(e){
      emit(CreateFeedError(e.toString()));
    }
  }


  addFeed(Feed feed){
    feeds.insert(0, feed);
    emit(GetFeedSuccess(feeds));
  }


  removeFeed(int indexOfFeed){
    feeds.removeAt(indexOfFeed);
    emit(GetFeedSuccess(feeds));
  }






updateFeed(Feed feed,int indexOfFeed){
  try{
  feeds.removeAt(indexOfFeed);
  feeds.insert(indexOfFeed,feed);
  emit(GetFeedSuccess(feeds));
  }catch(e){
    emit(GetFeedError(e.toString()));
  }
}


  


  //void getComments(Feed feed) async{}






}