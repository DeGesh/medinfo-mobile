class SubscriptionPayment{
  String id;
  dynamic amount;
  int date;
  String organizationId;
  String reference;
  String status;
  String userId;

  SubscriptionPayment({required this.id, required this.amount,required this.date,required this.organizationId,required this.reference,
  required this.status,required this.userId
  });

  Map<String,dynamic> toJson(){
    return {
      "payment_id" : id,"amount" : amount,"date" : date, "organization_id" : organizationId,
      "reference" : reference,"status" : status,"user_id" : userId
    };
  }

  factory SubscriptionPayment.fromJson(Map<String,dynamic> json){
    return SubscriptionPayment(id: json["payment_id"], amount: json["amount"], date: json["date"], organizationId: json["organization_id"], reference: json["reference"], status: json["status"], userId: json["user_id"]);
  }



}