class WorkExperience{
  String id;
  String from;
  String institution;
  String position;
  String staffId;
  String to;

  WorkExperience({required this.id,required this.from,required this.institution,required this.position,required this.staffId,required this.to});

  Map<String,dynamic> toJson(){
    return {
      "experience_id" : id,
      "from" : from,
      "institution" : institution,
      "position" : position,
      "staff_id" : staffId,
      "to" : to,
    };
  }


  factory WorkExperience.fromJson(Map<String,dynamic> json){
    return WorkExperience(id: json["experience_id"], from: json["from"], institution: json["institution"], position: json["position"], staffId: json["staff_id"], to: json["to"]);
  }
}