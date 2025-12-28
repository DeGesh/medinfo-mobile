import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/feed.dart';
import 'package:degesh/data/models/feed_comment.dart';

abstract class FeedStates{}
class FeedInitial extends FeedStates{}
class GettingFeeds extends FeedStates{}
class GetFeedError extends FeedStates{
  final String message;
  GetFeedError(this.message);
}

class GetFeedSuccess extends FeedStates{
  final List<Feed> feeds;
  GetFeedSuccess(this.feeds);
}

class CreatingFeed extends FeedStates{}
class CreateFeedError extends FeedStates{
  final String message;
  CreateFeedError(this.message);
}

class CreateFeedSuccess extends FeedStates{
  final Feed feed;
  CreateFeedSuccess(this.feed);
}



