class Support{
  String email;
  String phone;
  String id;

  Support({required this.id,required this.email,required this.phone});

  factory Support.fromJson(Map<String,dynamic> json){
    return Support(id: json["support_id"], email: json["email"], phone: json["phone"]);
  }
}