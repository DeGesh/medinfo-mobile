class Consent{
  String id;
  bool isAllowed;
  String organizationId;
  String staffId;
  String userId;

  Consent({required this.id,required this.isAllowed,required this.organizationId,required this.staffId,required this.userId});

  Map<String,dynamic> toJson(){
    return {
      "consent_id" : id,"is_allowed" : isAllowed,"organization_id" : organizationId,
      "staff_id" : staffId,"user_id" : userId
    };
  }


  factory Consent.fromJson(Map<String,dynamic> json){
    return Consent(id: json["consent_id"], isAllowed: json["is_allowed"], organizationId: json["organization_id"], staffId: json["staff_id"], userId: json["user_id"]);
  }




}