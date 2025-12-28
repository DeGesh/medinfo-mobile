import 'package:degesh/data/models/feed.dart';

abstract class UserFeedsStates{}
class UserFeedsInitial extends UserFeedsStates{}
class GettingUserFeeds extends UserFeedsStates{}
class GetUserFeedsError extends UserFeedsStates{
  final String message;
  GetUserFeedsError(this.message);
}
class GetUserFeedsSuccess extends UserFeedsStates{
  List<Feed> feeds;
  GetUserFeedsSuccess(this.feeds);
}