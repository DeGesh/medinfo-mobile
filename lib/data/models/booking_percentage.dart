class BookingPercentage{
  String id;
  double percentage;

  BookingPercentage({required this.id,required this.percentage});

  factory BookingPercentage.fromJson(Map<String,dynamic> json){
    return BookingPercentage(id: json["percentage_id"], percentage: json["percentage"]);
  }
}