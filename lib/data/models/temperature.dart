class Temperature{
  String id;
  String userId;
  int createdAt;
  double value;

  Temperature({required this.createdAt,required this.id,required this.userId,required this.value});

  Map<String,dynamic> toJson(){
    return {
      "id" : id,
      "userId" : userId,
      "createdAt" : createdAt,
      "value" : value
    };
  }

  factory Temperature.fromJson(Map<String,dynamic> json){
    return Temperature(createdAt: json["createdAt"], id: json["id"], userId: json["userId"], value: json["value"]);
  }
}