class StaffSalary{
  String id;
  double amount;
  String organizationId;
  String paymentMethod;
  String staffId;

  StaffSalary({required this.id,required this.amount,required this.organizationId,required this.paymentMethod,required this.staffId});

  Map<String,dynamic> toJson(){
    return {
      "salary_id" : id,
      "amount" : amount,
      "organization_id" : organizationId,
      "payment_method" : paymentMethod,
      "staff_id" : staffId
    };
  }

factory StaffSalary.fromJson(Map<String,dynamic> json){
  return StaffSalary(id: json["salary_id"], amount: json["amount"], organizationId: json["organization_id"], paymentMethod: json["payment_method"], staffId: json["staff_id"]);
}

 StaffSalary copyWith({String? staffId}){
  return StaffSalary(id: id, amount: amount, organizationId: organizationId, paymentMethod: paymentMethod, staffId: staffId ?? this.staffId);
 }



}