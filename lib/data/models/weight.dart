class Weight{
  String id;
  String userId;
  int createdAt;
  double value;

  Weight({required this.createdAt,required this.id,required this.userId,required this.value});

  Map<String,dynamic> toJson(){
    return {
      "id" : id,
      "userId" : userId,
      "createdAt" : createdAt,
      "value" : value
    };
  }

  factory Weight.fromJson(Map<String,dynamic> json){
    return Weight(createdAt: json["createdAt"], id: json["id"], userId: json["userId"], value: json["value"]);
  }
}