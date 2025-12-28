class Organization{
  String address;
  String agencyId;
  String city;
  String country;
  String description;
  String directorId;
  bool isPackageActive;
  String  license;
  String licenseType;
  String logo;
  String name;
  String id;
  String packageId;
  String specialization;
  int staffSize;
  String state;
  String status;

  Organization({required this.address,required this.agencyId,required this.city,required this.country,required this.description,
  required this.directorId,required this.id,required this.isPackageActive,required this.license,required this.licenseType,required this.logo,required this.name,required this.packageId,required this.specialization,required this.staffSize,required this.state,required this.status});

  Map<String,dynamic> toJson(){
    return {
      "organization_id" : id,"address" : address,"agency_id" : agencyId,"city" : city,
      "country" : country,
      "director_id" : directorId,
      "description" : description,"is_package_active" : isPackageActive,
      "license" : license, "license_type" : licenseType,"logo" : logo,
      "name" : name,"package_id" : packageId,"specialization" : specialization,"staff_size" : staffSize,
      "state" : state,
      "status" : status
      
    };
  }


  factory Organization.fromJson(Map<String,dynamic> json){
    return Organization(address: json["address"], agencyId: json["agency_id"], city: json["city"], country: json["country"], description: json["description"], directorId: json["director_id"], id: json["organization_id"], isPackageActive: json["is_package_active"], license: json["license"], licenseType: json["license_type"], logo: json["logo"], name: json["name"], packageId: json["package_id"], specialization: json["specialization"], staffSize: json["staff_size"], state: json["state"], status: json["status"]);
  }


 Organization copyWith({String? newLicense,String? newLogo}){
  return Organization(address: address, agencyId: agencyId, city: city, country: country, description: description, directorId: directorId, id: id, isPackageActive: isPackageActive, license: newLicense ??  this.license, licenseType: licenseType, logo: newLogo ?? this.logo, name: name, packageId: packageId, specialization: specialization, staffSize: staffSize, state: state, status: status);
 }

}