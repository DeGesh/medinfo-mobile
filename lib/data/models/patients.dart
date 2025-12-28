class Patients{
  String id;
  String city;
  String country;
  String name;
  String organizationId;
  String userId;

  Patients({required this.id,required this.city,required this.country,required this.name,required this.organizationId,required this.userId});

  Map<String,dynamic> toJson(){
    return {
      "patient_id" : id,
      "city" :  city,
      "country" : country,
      "name" : name,
      "organization_id" : organizationId,
      "user_id" : userId
    };
  }


  factory Patients.fromJson(Map<String,dynamic> json){
    return Patients(id: json["patient_id"], city: json["city"], country: json["country"], name: json["name"], organizationId: json["organization_id"], userId: json["user_id"]);
  }

}