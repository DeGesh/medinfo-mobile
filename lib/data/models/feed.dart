import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';

class Feed{
  String id;
  int comments;
  String content;
  int created;
  Timestamp date;
  String image;
  String status;
  String title;
  String userId;
  int views;

  Feed({required this.id,required this.comments,required this.content,required this.created,required this.date,required this.image,required this.status,required this.title,required this.userId,required this.views});

  Map<String,dynamic> toJson(){
    return {
      "feed_id" : id,
      "comments" : comments,
      "content" : content,
      "created" : created,
      "date" : date,
      "image" : image,
      "status" : status,
      "title" : title,
      "user_id" : userId,
      "views" : views
    };
  }


  factory Feed.fromJson(Map<String,dynamic> json){
    return Feed(id: json["feed_id"], comments: json["comments"], content: json["content"], created: json["created"], date: json["date"], image: json["image"], status: json["status"], title: json["title"], userId: json["user_id"], views: json["views"]);
  }

  Feed copyWith({String? image}){
    return Feed(id: id, comments: comments, content: content, created: created, date: date, image: image ?? this.image, status: status, title: title, userId: userId, views: views);
  }




}