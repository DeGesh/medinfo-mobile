import 'package:degesh/data/models/feed_comment.dart';

abstract class CommentsStates{}
class CommentsInitial extends CommentsStates{}
class GettingComments extends CommentsStates{}
class GetCommentsError extends CommentsStates{
  final String message;
  GetCommentsError(this.message);
}

class GetCommentsSuccess extends CommentsStates{
  final List<FeedComment> comments;
  GetCommentsSuccess(this.comments);
}