class PrescriptionSteps{
  String id;
  String prescription;
  String prescriptionId;
  int step;

  PrescriptionSteps({required this.id,required this.prescription,required this.prescriptionId,required this.step});

  Map<String,dynamic> toJson(){
    return {
      "id" : id,
     "prescription" : prescription,
     "prescription_id" : prescriptionId,
     "step" : step
    };
  }

  factory PrescriptionSteps.fromJson(Map<String,dynamic> json){
    return PrescriptionSteps(id: json["id"], prescription: json["presxription"], prescriptionId: json["prescription_id"], step: json["step"]);
  }
}