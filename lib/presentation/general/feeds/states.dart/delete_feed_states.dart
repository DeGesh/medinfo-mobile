abstract class DeleteFeedStates{}
class DeleteFeedInitial extends DeleteFeedStates{}
class DeletingFeed extends DeleteFeedStates{}
class DeleteFeedError extends DeleteFeedStates{
  final String message;
  DeleteFeedError(this.message);
}

class DeleteFeedSuccess extends DeleteFeedStates{
  final int indexOfFeed;
  DeleteFeedSuccess(this.indexOfFeed);
}
