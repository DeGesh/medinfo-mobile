class Service{
  String id;
  String description;
  String image;
  String name;
  String organizationId;

  Service({required this.id,required this.description,required this.image,required this.name,required this.organizationId});

  Map<String,dynamic> toJson(){
    return {
      "service_id" : id,
      "description" : description,
      "image" : image,
      "name" : name,
      "organization_id" : organizationId
    };
  }

  factory Service.fromJson(Map<String,dynamic> json){
    return Service(id: json["service_id"], description: json["description"], image: json["image"], name: json["name"], organizationId: json["organization_id"]);
  }


  Service copyWith({String? image}){
    return Service(id: id, description: description, image: image ?? this.image, name: name, organizationId: organizationId);
  }





}