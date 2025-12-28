class AppUser{
  String address;
  int age;
  String city;
  String country;
  String email;
  String gender;
  String image;
  String name;
  String phone;
  String position;
  String state;
  String status;
  String onlineStatus;
  bool terms;
  String title;
  String uid;
  String usertype;
  dynamic wallet;


  AppUser({required this.address,required this.age,required this.city,required this.country,required this.email,
  required this.gender,required this.image,required this.name,required this.phone,required this.position,required this.state,required this.status,required this.terms,required this.title,
  required this.uid,required this.usertype,required this.wallet,required this.onlineStatus
  });


  Map<String,dynamic> toJson(){
    return {
      "address" : address,"age" : age,"city" : city,"country" : country,"email" : email,
      "gender" : gender, "image" : image,"name" : name,"phone" : phone, "position" : position,
      "state" : state,"status" : status,"terms" : terms,"title" : title,"uid" : uid,"usertype" : usertype,
      "online_status" : onlineStatus,
      "wallet" : wallet
    };
  }


  factory AppUser.fromJson (Map<String,dynamic> json){
    return AppUser(address: json["address"], age: json["age"], city: json["city"], country: json["country"], email: json["email"], 
    gender: json["gender"], image: json["image"], name: json["name"], phone: json["phone"], position: json["position"], 
    state: json["state"], status: json["status"], onlineStatus: json["online_status"], terms: json["terms"], title: json["title"], uid: json["uid"], usertype: 
    json["usertype"], wallet: json["wallet"]);

  }


  AppUser copyWith({String? address,int? age,String? city, String? country,String? email,String? gender,String? image,String? name,String? phone,String? position,String?state,
  String? status, bool? terms,String? title,String? uid,String? usertype,double? wallet,String? onlineStatus}){
    return AppUser(address: address ?? this.address, age: age ?? this.age, city: city ?? this.city, country: country ?? this.country, email: email ?? this.email, 
    gender: gender ?? this.gender, image: image ?? this.image, name: name ?? this.name, phone: phone ?? this.phone, position: position ?? this.position, state: state ?? this.state, 
    status: status ?? this.status, terms: terms ?? this.terms, title: title ?? this.title, uid: uid ?? this.uid, usertype: usertype ?? this.usertype, wallet: wallet ?? this.wallet,onlineStatus: onlineStatus ?? this.onlineStatus);
  }





}