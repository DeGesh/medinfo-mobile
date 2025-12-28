class SugarLevel{
  String id;
  String userId;
  int createdAt;
  double value;

  SugarLevel({required this.createdAt,required this.id,required this.userId,required this.value});

  Map<String,dynamic> toJson(){
    return {
      "id" : id,
      "userId" : userId,
      "createdAt" : createdAt,
      "value" : value
    };
  }

  factory SugarLevel.fromJson(Map<String,dynamic> json){
    return SugarLevel(createdAt: json["createdAt"], id: json["id"], userId: json["userId"], value: json["value"]);
  }
}