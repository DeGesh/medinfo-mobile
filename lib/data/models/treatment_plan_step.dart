class TreatmentPlanStep{
  String id;
  String plan;
  String planId;
  String step;

  TreatmentPlanStep({required this.id,required this.plan,required this.planId,required this.step});

  Map<String,dynamic> toJson(){
    return {
      "id" : id,
      "plan" : plan,
      "plan_id" : planId,
      "step" : step
    };
  }

  factory TreatmentPlanStep.fromJson(Map<String,dynamic> json){
    return TreatmentPlanStep(id: json["id"], plan: json["plan"], planId: json["plan_id"], step: json["step"]);
  }
}