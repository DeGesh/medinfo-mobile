class FeedComment{
  String id;
  String comment;
  String commentorId;
  String feedId;

  FeedComment({required this.comment,required this.commentorId,required this.feedId,required this.id});

  Map<String,dynamic> toJson(){
    return {
      "comment_id" : id,
      "comment" : comment,
      "commentor_id" : commentorId,
      "feed_id" : feedId
    };
  }



  factory FeedComment.fromJson(Map<String,dynamic> json){
    return FeedComment(comment: json["comment"], commentorId: json["commentor_id"], feedId: json["feed_id"], id: json["comment_id"]);
  }
}