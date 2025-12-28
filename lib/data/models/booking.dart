class Booking{
  String id;
  double amount;
  int created;
  String date;
  String description;
  String organizationId;
  String scheduleId;
  String specialization;
  String staffId;
  String status;
  String symptoms;
  String userId;

  Booking({required this.id,required this.amount,required this.created,
  required this.date,required this.description,required this.organizationId,required this.scheduleId,
  required this.specialization,required this.staffId,required this.status,required this.symptoms,required this.userId});

  Map<String,dynamic> toJson(){
    return {
      "booking_id" : id,
      "amount" : amount,"created" : created,"date" : date,
      "description" : description,"organization_id" : organizationId,"schedule_id" : scheduleId,
       "specialization" : specialization,"staff_id" : staffId,"status" : status,"symptoms" : symptoms,
       "user_id" : userId
    };
  }


  factory Booking.fromJson(Map<String,dynamic> json){
    return Booking(id: json["booking_id"], amount: json["amount"], 
    created: json["created"], 
    date: json["date"], description: json["description"], 
    organizationId: json["organization_id"], scheduleId: json["schedule_id"],
     specialization: json["specialization"], staffId: json["staff_id"], 
     status: json["status"],
     symptoms: json["symptoms"], userId: json["user_id"]);
  }


}