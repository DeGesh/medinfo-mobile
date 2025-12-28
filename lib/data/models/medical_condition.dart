class MedicalCondition{
  String id;
  String condition;
  String description;
  String userId;

  MedicalCondition({required this.condition,required this.description,required this.id,required this.userId});

  Map<String,dynamic> toJson(){
    return {
      "condition_id" : id,
      "condition" : condition,
      "user_id" : userId,
      "description" : description
    };
  }

  factory MedicalCondition.fromJson(Map<String,dynamic> json){
    return MedicalCondition(condition: json["condition"], description: json["description"], id: json["condition_id"], userId: json["user_id"]);
  }
}