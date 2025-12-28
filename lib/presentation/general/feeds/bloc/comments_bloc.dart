import 'package:degesh/data/models/feed.dart';
import 'package:degesh/data/models/feed_comment.dart';
import 'package:degesh/domain/repositories/feed_repo.dart';
import 'package:degesh/presentation/general/feeds/states.dart/comments_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CommentsBloc extends Cubit<CommentsStates>{
  final FeedRepo feedRepo;
  CommentsBloc({required this.feedRepo}) : super(CommentsInitial());

  List<FeedComment> comments = [];

  void getComments(Feed feed) async{
      try{
        emit(GettingComments());
        List<FeedComment> feedComments = await feedRepo.getFeedComments(feed.id);
        comments = feedComments;
        emit(GetCommentsSuccess(comments));
      }catch(e){
        emit(GetCommentsError(e.toString()));
      }
  }


  addComment(FeedComment comment){
    try{
      comments.add(comment);
      emit(GetCommentsSuccess(comments));
    }catch(e){
      emit(GetCommentsError(e.toString()));
    }
  }



  removeComment(int commentIndex){
    comments.removeAt(commentIndex);
    emit(GetCommentsSuccess(comments));
  }
}