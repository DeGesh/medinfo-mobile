import 'package:degesh/data/models/feed_comment.dart';

abstract class PostCommentStates{}
class PostCommentInitial extends PostCommentStates{}
class PostingComment extends PostCommentStates{}
class PostCommentError extends PostCommentStates{
  final String message;
  PostCommentError(this.message);
}
class PostCommentSuccess extends PostCommentStates{
  final FeedComment comment;
  PostCommentSuccess(this.comment);
}