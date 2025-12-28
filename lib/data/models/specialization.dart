class Specialization{
  String id;
  String specialization;

  Specialization({required this.id,required this.specialization});

  Map<String,dynamic> toJson(){
    return {
      "specialization_id" : id,
      "specialization" : specialization
    };
  }

 factory Specialization.fromJson(Map<String,dynamic> json){
  return Specialization(id: json["specialization_id"], specialization: json["specialization"]);
 }
}