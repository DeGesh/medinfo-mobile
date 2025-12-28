class Schedule{
  String id;
  String day;
  String staffId;
  String timeFrom;
  String timeTo;

  Schedule({required this.id,required this.day,required this.staffId,required this.timeFrom,required this.timeTo});

  Map<String,dynamic> toJson(){
    return {
      "schedule_id" : id,
      "day" : day,
      "staff_id" : staffId,
      "time_from" : timeFrom,
      "time_to" : timeTo
    };
  }

  factory Schedule.fromJson(Map<String,dynamic> json){
    return Schedule(id: json["schedule_id"], day: json["day"], staffId: json["staff_id"], timeFrom: json["time_from"], timeTo: json["time_to"]);
  }


}