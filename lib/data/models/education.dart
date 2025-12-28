class Education{
  String id;
  String from;
  String institution;
  String staffId;
  String to;

  Education({required this.id,required this.from,required this.institution,required this.staffId,required this.to});

  

  Map<String,dynamic> toJson(){
    return {
      "education_id" : id,
      "from" : from,
      "institution" : institution,
      "staff_id" : staffId,
      "to" : to
    };
  }


  factory Education.fromJson(Map<String,dynamic> json){
    return Education(id: json["education_id"], from: json["from"], institution: json["institution"], staffId: json["staff_id"], to: json["to"]);
  }

}