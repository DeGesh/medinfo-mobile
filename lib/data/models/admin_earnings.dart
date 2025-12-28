class AdminEarnings{
  String id;
  double amount;
  String bookingId;
  String day;
  String earnedFrom;
  String month;
  int week;
  String year;

  AdminEarnings({
    required this.id,
    required this.amount,
    required this.bookingId,
    required this.day,
    required this.earnedFrom,
    required this.month,
    required this.week,
    required this.year
  });



  Map<String,dynamic> toJson(){
    return {
      "earning_id" : id,
      "amount" : amount,
      "booking_id" : bookingId,
      "day" : day,
      "earned_from" : earnedFrom,
      "month" : month,
      "week" : week,
      "year" : year
    };
  }

factory AdminEarnings.fromJson(Map<String,dynamic> json){
  return AdminEarnings(id: json["earning_id"], amount: json["amount"], bookingId: json["booking_id"], day: json["day"], earnedFrom: json["earned_from"], month: json["month"], week: json["week"], year: json["year"]);
}


}