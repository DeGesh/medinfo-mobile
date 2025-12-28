import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/feed.dart';

abstract class LoadFeedStates{}
class LoadFeedInitial extends LoadFeedStates{}

class LoadingFeed extends LoadFeedStates{}
class LoadFeedError extends LoadFeedStates{
  final String error;
  LoadFeedError(this.error);
}

class LoadFeedSuccess extends LoadFeedStates{
  final Feed feed;
  final AppUser author;
  final int indexOfFeed;
  LoadFeedSuccess(this.feed,this.author,this.indexOfFeed);
}