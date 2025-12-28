class Ads{
  String id;
  String adsType;
  String adsTypeId;
  String banner;
  String country;
  int currentCount;
  String description;
  int duration;
  int expectedCount;
  String link;
  String status;
  double total;
  String userId;
  int views;

  Ads({required this.id,required this.adsType,required this.adsTypeId,required this.banner,required this.country,required this.currentCount,required this.description,
  required this.duration,required this.expectedCount,required this.link,required this.status,required this.total,required this.userId,required this.views});


  Map<String,dynamic> toJson(){
    return {"ads_id" : id,"ads_type" : adsType,"ads_type_id" : adsTypeId,"banner" : banner,"country": country,"current_count" : currentCount,"description" : description,
    "duration" : duration,"expected_count" : expectedCount,"link":link,"status":status,"total" : total,"user_id" : userId,"views": views};
  }

  factory Ads.fromJson(Map<String,dynamic> json){
    return Ads(id: json["ads_id"], adsType: json["ads_type"], adsTypeId: json["ads_type_id"], banner: json["banner"], country: json["country"], currentCount: json["current_count"], description: json["description"],
     duration: json["duration"], expectedCount: json["expected_count"], link: json["link"], status: json["status"], total: json["total"], userId: json["user_id"], views: json["views"]);
  }


  Ads copyWith({String? banner}){
    return Ads(id: id, adsType: adsType, adsTypeId: adsTypeId, banner: banner ?? this.banner, country: country, 
    currentCount: currentCount, description: description, duration: duration, expectedCount: expectedCount, link: link, 
    status: status, total: total, userId: userId, views: views);
  }


}