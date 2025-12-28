class BloodPressure{
  String id;
  String userId;
  int createdAt;
  double value;

  BloodPressure({required this.createdAt,required this.id,required this.userId,required this.value});

  Map<String,dynamic> toJson(){
    return {
      "id" : id,
      "userId" : userId,
      "createdAt" : createdAt,
      "value" : value
    };
  }

  factory BloodPressure.fromJson(Map<String,dynamic> json){
    return BloodPressure(createdAt: json["createdAt"], id: json["id"], userId: json["userId"], value: json["value"]);
  }
}