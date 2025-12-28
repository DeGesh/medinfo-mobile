class Allergy{
  String id;
  String allergy;
  String userId;
  String description;

  Allergy({required this.id,required this.allergy,required this.description,required this.userId});

  Map<String,dynamic> toJson(){
    return {
    "allergy_id" : id,
    "allergy" : allergy,
    "user_id" : userId,
    "description" : description
    };
  }

  factory Allergy.fromJson(Map<String,dynamic>json){
    return Allergy(id: json["allergy_id"], allergy: json["allergy"], description: json["description"], userId: json["user_id"]);
  }

  




}