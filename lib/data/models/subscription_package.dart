class SubscriptionPackage{
  String id;
  dynamic amount;
  String description;
  int duration;
  String name;

  SubscriptionPackage({required this.id,required this.amount,required this.description,required this.duration,required this.name});

  factory SubscriptionPackage.fromJson(Map<String,dynamic> json){
    return SubscriptionPackage(id: json["subscription_id"], amount: json["amount"], description: json["description"], duration: json["duration"], name: json["name"]);
  }

}