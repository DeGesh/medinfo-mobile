class DollarRate{

  double rate;
  DollarRate({required this.rate});

  factory DollarRate.fromJson(Map<String,dynamic> json){
    return DollarRate(rate:json["rate"]);
  }
}