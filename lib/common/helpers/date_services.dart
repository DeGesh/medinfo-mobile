import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateServices{


  int weekOfTheYear(){
   DateTime kita=DateTime.now();
    int d=DateTime.parse("${kita.year}-01-01").millisecondsSinceEpoch;
    int t= kita.millisecondsSinceEpoch;
    double daydiff= (t- d)/(1000 * (3600 * 24));
    double week= daydiff/7;
    return week.ceil();
  }

  String monthOfTheYear(){
    var month = DateFormat('MMMM').format(DateTime.now());
    return month;
  }

  String dayOfTheWeek(){
    var day = DateFormat('EEEE').format(DateTime.now());
    return day;
  }


  String timeOfTheDay(BuildContext context){
    var time = TimeOfDay.now().format(context);
    return time.toString();
  }

  String year(){
    var year = DateFormat('y').format(DateTime.now());
    return year;
  }
}