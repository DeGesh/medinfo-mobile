class Prescription{
  String author;
  String clinic;
  String date;
  String id;
  String name;
  String time;
  String userId;

  Prescription({required this.author,required this.clinic,required this.date,required this.id,required this.name,required this.time,required this.userId});
 
  Map<String,dynamic> toJson(){
    return {
      "author" : author,
      "clinic" : clinic,
      "date" : date,
      "id" : id,
      "name" : name,
      "time" : time,
      "user_id" : userId
    };
  }

  factory Prescription.fromJson(Map<String,dynamic> json){
    return Prescription(author: json["author"], clinic: json["clinic"], date: json["date"], id: json["id"], name: json["name"], time: json["time"], userId: json["user_id"]);
  }
}