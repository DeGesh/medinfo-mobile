class AdminWallet{
  String id;
  double balance;
  AdminWallet({required this.id,required this.balance});

  Map<String,dynamic> toJson(){
    return {
      "wallet_id" : id,
      "balance" : balance
    };
  }


  factory AdminWallet.fromJson(Map<String,dynamic>json){
    return AdminWallet(id: json["wallet_id"], balance: json["balance"]);
  }




}