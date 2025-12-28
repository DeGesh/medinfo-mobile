import 'package:degesh/data/models/feed_comment.dart';
import 'package:degesh/domain/repositories/feed_repo.dart';
import 'package:degesh/presentation/general/feeds/states.dart/post_comment_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostCommentBloc extends Cubit<PostCommentStates>{
  final FeedRepo feedRepo ;
  PostCommentBloc({required this.feedRepo}) : super(PostCommentInitial());


  void postComment(FeedComment comment) async{
    try{
      emit(PostingComment());
      FeedComment responseData = await feedRepo.postComment(comment);
      emit(PostCommentSuccess(responseData));
    }catch(e){
      emit(PostCommentError(e.toString()));
    }
  }
}