class AdsTypes{
  String id;
  String description;
  String type;

  AdsTypes({required this.id,required this.description,required this.type});

  Map<String,dynamic> toJson(){
    return{
      "id" : id,"description" : description,"type" : type
    };
  }


  factory AdsTypes.fromJson(Map<String,dynamic>json){
    return AdsTypes(id: json["id"], description: json["description"], type: json["type"]);
  }





}