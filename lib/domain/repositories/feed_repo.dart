import 'package:degesh/data/models/feed.dart';
import 'package:degesh/data/models/feed_comment.dart';

abstract class FeedRepo{

  Future<List<Feed>> getFeeds(int? limit);
  Future<List<Feed>> getFeedsByUser(String uid,String? feedId);
  Future<Feed> getFeed(String feedId);
  Future<List<FeedComment>> getFeedComments(String feedId);
  Future<String> deleteFeed(Feed feed);
  Future<String> deleteComment(FeedComment comment);
  Future<Feed> createFeed(Feed feed);
  Future<Feed> updateFeedViews(Feed feed);
  Future<FeedComment> postComment(FeedComment comment);

}