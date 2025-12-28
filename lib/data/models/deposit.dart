class Deposit{
  String id;
  double amount;
  int date;
  String reference;
  String status;
  String userId;

  Deposit({required this.id,required this.amount,required this.date,required this.reference,required this.status,required this.userId});

  Map<String,dynamic> toJson(){
    return {
      "deposit_id" : id,
      "amount" : amount,
      "date" : date,
      "reference" : reference,
      "status" : status,
      "user_id" : userId
    };
  }


  factory Deposit.fromJson(Map<String,dynamic> json){
    return Deposit(id: json["deposit_id"], amount: json["amount"], date: json["date"], reference: json["reference"], status: json["status"], userId: json["user_id"]);
  }
}