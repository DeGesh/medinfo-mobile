class DirectorNotification{
  String id;
  String content;
  int date;
  String directorId;
  String identificationId;
  String name;
  String notificationType;
  String organizationId;
  String status;


  DirectorNotification({required this.id,required this.content,required this.date,required this.directorId,required this.identificationId,required this.name,required this.notificationType,required this.organizationId,required this.status});

  Map<String,dynamic> toJson(){
    return {
      "notification_id" : id,"content" :content,"date" : date,"director_id" : directorId,
      "identification_id" : identificationId,"name"  : name,"notification_type" : notificationType,"organization_id" : organizationId,"status" : status
    };
  }


  factory DirectorNotification.fromJson(Map<String,dynamic>json){
    return DirectorNotification(id: json["notification_id"], content: 
    json["content"], date: json["date"], 
    directorId: json["director_id"], identificationId: json["identification_id"], 
    name: json["name"], notificationType: json["notification_type"], 
    organizationId: json["organization_id"], status: json["status"]);
  }

}