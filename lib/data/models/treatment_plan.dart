class TreatmentPlan{
  String id;
  String author;
  String clinic;
  String date;
  String documentUrl;
  String name;
  String note;
  String time;
  String userId;

  TreatmentPlan({required this.id,required this.author,required this.clinic,required this.date,required this.documentUrl,required this.name,required this.note,required this.time,required this.userId});
  Map<String,dynamic> toJson(){
    return {
      "record_id" : id,
      "author" : author,
      "clinic" : clinic,
      "date" : date,
      "documenturl" : documentUrl,
      "name" : name,
      "note" : note,
      "time" : time,
      "user_id" : userId
    };
  }

  factory TreatmentPlan.fromJson(Map<String,dynamic> json){
    return TreatmentPlan(id: json["record_id"], author: json["author"], clinic: json["clinic"], date: json["date"], documentUrl: json["documenturl"], name: json["name"], note: json["note"], time: json["time"], userId: json["user_id"]);
  }

  TreatmentPlan copyWith({String? documentUrl}){
    return TreatmentPlan(id: id, author: author, clinic: clinic, date: date, documentUrl: documentUrl ?? this.documentUrl, name: name, note: note, time: time, userId: userId);
  }
}