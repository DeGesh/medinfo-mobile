class BookingAppointment{
  String id;
  String bookingId;
  String date;
  String staffId;
  String staffPrescription;
  String staffRecommendation;
  String status;
  String time;
  String userAttendance;
  String userId;

  BookingAppointment({required this.id,required this.bookingId,required this.date,required this.staffPrescription,required this.staffId,required this.staffRecommendation,required this.status,required this.time,required this.userAttendance,required this.userId});

  Map<String,dynamic> toJson(){
    return {
      "appointment_id" : id,
      "booking_id" : bookingId,
      "date" : date,
      "staff_id" : staffId,
      "staff_prescription" : staffPrescription,
      "staff_recommendation" : staffRecommendation,
      "status" : status,
      "time" : time,
      "user_attendance" : userAttendance,
      "user_id" : userId
    };
  }

  factory BookingAppointment.fromJson(Map<String,dynamic> json){
    return BookingAppointment(id: json["appointment_id"], bookingId: json["booking_id"], date: json["date"], staffPrescription: json["staff_prescription"], staffId: json["staff_id"], staffRecommendation: json["staff_recommendation"], status: json["status"], time: json["time"], userAttendance: json["user_attendance"], userId: json["user_id"]);
  }
}