import 'package:degesh/data/models/feed_comment.dart';
import 'package:degesh/domain/repositories/feed_repo.dart';
import 'package:degesh/presentation/general/feeds/states.dart/delete_comment_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeleteCommentBloc extends Cubit<DeleteCommentStates>{
  final FeedRepo feedRepo;
  DeleteCommentBloc({required this.feedRepo}) : super(DeleteCommentInitial());


  void deleteComment(FeedComment comment,commentIndex) async{
    try{
      emit(DeletingComment());
      String responseData = await feedRepo.deleteComment(comment);
      if(responseData == "comment deleted successfully"){
        emit(DeleteCommentSuccess(commentIndex));
      }else{
        emit(DeleteCommentError("comment could not be deleted"));
      }
    }catch(e){
      emit(DeleteCommentError(e.toString()));
    }
  }
}