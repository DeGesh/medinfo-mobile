class OrganizationTransaction{
  String id;
  dynamic amount;
  int created;
  String day;
  String month;
  String organizationId;
  String paymentReason;
  String reciever;
  String recieverImage;
  String recieverName;
  String sender;
  String time;
  String week;
  String year;

  OrganizationTransaction({required this.id,required this.amount,required this.created,required this.day,required this.month,required this.organizationId,required this.paymentReason,required this.reciever,required this.recieverImage,required this.recieverName,required this.sender,required this.time,required this.week,required this.year});

  Map<String,dynamic> toJson(){
    return {
      "transaction_id" : id,"amount" : amount, "created" : created, "day" : day,"month" : month,
      "organization_id" : organizationId, "payment_reason" : paymentReason,"reciever" : reciever,"reciever_image" : recieverImage,
      "reciever_name" : recieverName,"sender" : sender,"time" : time,"week" : week, "year" : year
    };
  }


  factory OrganizationTransaction.fromJson(Map<String,dynamic> json){
    return OrganizationTransaction(id: json["transaction_id"], amount: json["amount"], created: json["created"], day: json["day"], month: json["month"], organizationId: json["organization_id"], paymentReason: json["payment_reason"], reciever: json["reciever"], recieverImage: json["reciever_image"], recieverName: json["reciever_name"], sender: json["sender"], time: json["time"], week: json["week"], year: json["year"]);
  }







}