class AdsCost{
  double cost;
  String id;
  AdsCost({required this.cost,required this.id});


Map<String,dynamic> toJson(){
  return {"id": id,"cost" : cost};
}

factory AdsCost.fromJson(Map<String,dynamic> json){
  return AdsCost(cost: json['cost'], id: json['id']);
}

}