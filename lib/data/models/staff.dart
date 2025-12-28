class Staff{
  String id;
  String about;
  String level;
  String organizationId;
  String qualification;
  int rating;
  int reviews;
  String specialization;
  String status;

  Staff({required this.id,required this.about,required this.level,required this.organizationId,required this.qualification,required this.rating,required this.reviews,required this.specialization,required this.status});
  Map<String,dynamic> toJson(){
    return {
      "staff_id" : id,
      "about" : about,
      "level" : level,
      "organization_id" : organizationId,
      "qualification" : qualification,
      "rating" : rating,
      "reviews" : reviews,
      "specialization" : specialization,
      "status" : status
    };
  }

  factory Staff.fromJson(Map<String,dynamic> json){
    return Staff(id: json["staff_id"], about: json["about"], level: json["level"], organizationId: json["organization_id"], qualification: json["qualification"], rating: json["rating"], reviews: json["reviews"], specialization: json["specialization"], status: json["status"]);
  }


  Staff copyWith({String? id}){
    return Staff(id: id ?? this.id, about: about, level: level, organizationId: organizationId, qualification: qualification, rating: rating, reviews: reviews, specialization: specialization, status: status);
  }
}