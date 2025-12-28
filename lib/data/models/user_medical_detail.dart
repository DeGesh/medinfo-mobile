class UserMedicalDetail{
  String id;
  String bloodGroup;
  String genotype;
  double height;
  String userId;
  
  UserMedicalDetail({required this.id,required this.bloodGroup,required this.genotype,required this.height,required this.userId});
  
  Map<String,dynamic> toJson(){
    return {
      "details_id" : id,
      "blood_group" : bloodGroup,
      "genotype" : genotype,
      "height" : height,
      "user_id" : userId
    };
  }

  factory UserMedicalDetail.fromJson(Map<String,dynamic> json){
    return UserMedicalDetail(id: json["details_id"], bloodGroup: json["blood_group"], genotype: json["genotype"], height: json["height"], userId: json["user_id"]);
  }


}