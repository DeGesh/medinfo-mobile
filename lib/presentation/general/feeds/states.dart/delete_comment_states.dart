abstract class DeleteCommentStates{}
class DeleteCommentInitial extends DeleteCommentStates{}
class DeletingComment extends DeleteCommentStates{}
class DeleteCommentError extends DeleteCommentStates{
  final String message;
  DeleteCommentError(this.message);
}

class DeleteCommentSuccess extends DeleteCommentStates{
  final int indexOfComment;
  DeleteCommentSuccess(this.indexOfComment);
}
