class Subscription{
  String id;
  int currentCount;
  int expectedCount;
  String organizationId;
  String packageId;
  String packageName;
  String status;

  Subscription({required this.id,required this.currentCount,required this.expectedCount,required this.organizationId,required this.packageId,required this.packageName,required this.status});
  Map<String,dynamic> toJson(){
    return {
      "subscription_id" : id,
      "current_count" : currentCount,
      "expected_count" : expectedCount,
      "organization_id" : organizationId,
      "package_id" : packageId,
      "package_name" : packageName,
      "status" : status
    };
  }

  factory Subscription.fromJson(Map<String,dynamic> json){
    return Subscription(id: json["subscription_id"], currentCount: json["current_count"], expectedCount: json["expected_count"], organizationId: json["organization_id"], packageId: json["package_id"], packageName: json["package_name"], status: json["status"]);
  }
}