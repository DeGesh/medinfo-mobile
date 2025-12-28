import 'package:degesh/data/models/feed.dart';
import 'package:degesh/data/models/feed_comment.dart';
import 'package:degesh/domain/repositories/feed_repo.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';

class FeedRepoImp implements FeedRepo{
  CollectionReference feedsCollection = FirebaseFirestore.instance.collection("feeds");
  CollectionReference commentsCollection = FirebaseFirestore.instance.collection("feed_comments");


  @override
  Future<List<Feed>> getFeedsByUser(String uid,String? feedId) async{
   try{
    if(feedId == null){
         final feedsSnapshot = await feedsCollection.where("user_id",isEqualTo: uid).orderBy("views",descending: true).get();
        final List<Feed> feeds = feedsSnapshot.docs.map((doc) => Feed.fromJson(doc.data() as Map<String,dynamic>)).toList();
     return feeds; 
    }else{
         final feedsSnapshot = await feedsCollection.where("user_id",isEqualTo: uid).where("feed_id",isNotEqualTo: feedId).orderBy("views",descending: true).get();
        final List<Feed> feeds = feedsSnapshot.docs.map((doc) => Feed.fromJson(doc.data() as Map<String,dynamic>)).toList();
     return feeds; 
    }
   }catch(e){
    throw Exception(e.toString());
   }
  }


  @override
  Future<List<Feed>> getFeeds(int? limit)  async{
   try{
    if(limit == null){
      final feedsSnapshot = await feedsCollection.orderBy("views",descending: true).get();
        final List<Feed> feeds = feedsSnapshot.docs.map((doc) => Feed.fromJson(doc.data() as Map<String,dynamic>)).toList();
     return feeds;
    }else{
      final feedsSnapshot = await feedsCollection.orderBy("views",descending: true).limit(limit).get();
        final List<Feed> feeds = feedsSnapshot.docs.map((doc) => Feed.fromJson(doc.data() as Map<String,dynamic>)).toList();
     return feeds;
    }
   
   }catch(e){
    throw Exception(e.toString());
   }
  }


  @override
  Future<Feed> getFeed(String feedId) async{
   try{
    final feedSnapshot = await feedsCollection.doc(feedId).get();
    final Feed feed = Feed.fromJson(feedSnapshot.data() as Map<String,dynamic>);
    return feed;
   }catch(e){
    throw Exception(e.toString());
   }
  }


   @override
  Future<List<FeedComment>> getFeedComments(String feedId) async{
   try{
    final commentsSnapshot = await  commentsCollection.where("feed_id",isEqualTo: feedId).get();
    final List<FeedComment> comments = commentsSnapshot.docs.map((doc) => FeedComment.fromJson(doc.data() as Map<String,dynamic>)).toList();
    return comments; 
   }catch(e){
    throw Exception(e.toString());
   }
  }



  @override
  Future<String> deleteFeed(Feed feed) async{
   try{
    final comments = await commentsCollection.where("feed_id",isEqualTo: feed.id).get();
    for(var comment in comments.docs){
     await commentsCollection.doc(comment["comment_id"]).delete();
    }
    await feedsCollection.doc(feed.id).delete();
    return "feed deleted successfully";
   }catch(e){
    throw Exception(e.toString());
   }
  }


  @override
  Future<String> deleteComment(FeedComment comment) async{
    try{
      final feedSnapshot = await feedsCollection.doc(comment.feedId).get();
       await feedsCollection.doc(comment.feedId).update({
        "comments" : feedSnapshot["comments"] - 1
       });
      await commentsCollection.doc(comment.id).delete();
      return "comment deleted successfully";
    }catch(e){
      throw Exception(e.toString());
    }
  }


  @override
  Future<Feed> createFeed(Feed feed) async{
    try{
      await feedsCollection.doc(feed.id).set(feed.toJson());
      return feed;
    }catch(e){
      throw Exception(e.toString());
    }
  }

  



  @override
  Future<Feed> updateFeedViews(Feed feed) async{
   try{
    await feedsCollection.doc(feed.id).update({
     "views" : feed.views + 1
    });
    final feedSnapshot = await feedsCollection.doc(feed.id).get();
    final Feed returnFeed = Feed.fromJson(feedSnapshot.data() as Map<String,dynamic>);
    return returnFeed;
   }catch(e){
    throw Exception(e.toString());
   }
  }




  @override
  Future<FeedComment> postComment(FeedComment comment) async{
    try{
     await commentsCollection.doc(comment.id).set(comment.toJson());
     return comment;
    }catch(e){
      throw Exception(e.toString());
    }
  }



}