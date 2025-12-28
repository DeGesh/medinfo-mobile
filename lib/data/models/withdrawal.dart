class Withdrawal{
  String id;
  String accountName;
  String accountNumber;
  double amount;
  String bank;
  int date;
  String status;
  String userId;

  Withdrawal({required this.id,required this.accountName,required this.accountNumber,required this.amount,required this.bank,required this.date,required this.status,required this.userId});
  Map<String,dynamic> toJson(){
    return {
      "withdraw_id" : id,
      "account_name" : accountName,
      "account_number" : accountNumber,
      "amount" : amount,
      "bank" : bank,
      "date" : date,
      "status" : status,
      "user_id" : userId
    };
  }

  factory Withdrawal.fromJson(Map<String,dynamic> json){
    return Withdrawal(id: json["withdraw_id"], accountName: json["account_name"], accountNumber: json["account_number"], amount: json["amount"], bank: json["bank"], date: json["date"], status: json["status"], userId: json["user_id"]);
  
  }
}