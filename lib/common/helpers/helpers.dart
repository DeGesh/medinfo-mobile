import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

class Helpers{
  double bmiCalculation({required double height,required double weight}){
    double result = (weight) / (height * height);
    return result;
  }


  Text bmiVerdict(double bmiValue){
    if(bmiValue < 16){
      return Text("Severe Thinness",style:GoogleFonts.nunitoSans(color:Colors.orange,fontSize:14.0,fontWeight:FontWeight.bold));
    }else if(bmiValue > 18.6 && bmiValue <= 25){
       return Text("Normal",style:GoogleFonts.nunitoSans(color:Colors.green,fontSize:14.0,fontWeight:FontWeight.bold));
    }else if(bmiValue > 25 && bmiValue < 30){
       return Text("Overweight",style:GoogleFonts.nunitoSans(color:Colors.redAccent,fontSize:14.0,fontWeight:FontWeight.bold));
    }else{
       return Text("Obese",style:GoogleFonts.nunitoSans(color:Colors.red,fontSize:14.0,fontWeight:FontWeight.bold));
    }
  }




   Text temperatureVerdict(double bmiValue){
    if(bmiValue < 38){
      return Text("Severe cold",style:GoogleFonts.nunitoSans(color:Colors.orange,fontSize:14.0,fontWeight:FontWeight.bold));
    }else if(bmiValue > 38 && bmiValue <= 39){
       return Text("Normal",style:GoogleFonts.nunitoSans(color:Colors.green,fontSize:14.0,fontWeight:FontWeight.bold));
    }else if(bmiValue > 39 && bmiValue < 41){
       return Text("Fever",style:GoogleFonts.nunitoSans(color:Colors.redAccent,fontSize:14.0,fontWeight:FontWeight.bold));
    }else{
       return Text("High Fever",style:GoogleFonts.nunitoSans(color:Colors.red,fontSize:14.0,fontWeight:FontWeight.bold));
    }
  }


  Text bloodPressureVerdict(int bmiValue){
     if(bmiValue < 80){
      return Text("Low Blood Pressure",style:GoogleFonts.nunitoSans(color:Colors.orange,fontSize:14.0,fontWeight:FontWeight.bold));
    }else if(bmiValue > 80 && bmiValue <= 90){
       return Text("Normal Blood Pressure",style:GoogleFonts.nunitoSans(color:Colors.green,fontSize:14.0,fontWeight:FontWeight.bold));
    }else if(bmiValue > 90 && bmiValue < 120){
       return Text("High Blood Pressure 1",style:GoogleFonts.nunitoSans(color:Colors.redAccent,fontSize:14.0,fontWeight:FontWeight.bold));
    }else{
       return Text("High Blood Pressure",style:GoogleFonts.nunitoSans(color:Colors.red,fontSize:14.0,fontWeight:FontWeight.bold));
    }
  }




  
  Text sugarLevelVerdict(double bmiValue){
     if(bmiValue < 90){
      return Text("Low Sugar Level",style:GoogleFonts.nunitoSans(color:Colors.orange,fontSize:14.0,fontWeight:FontWeight.bold));
    }else if(bmiValue >= 90 && bmiValue <= 120){
       return Text("Normal Sugar Level",style:GoogleFonts.nunitoSans(color:Colors.green,fontSize:14.0,fontWeight:FontWeight.bold));
    }else if(bmiValue > 120 && bmiValue < 160){
       return Text("Pre Diabetes",style:GoogleFonts.nunitoSans(color:Colors.redAccent,fontSize:14.0,fontWeight:FontWeight.bold));
    }else{
       return Text("Diabetic",style:GoogleFonts.nunitoSans(color:Colors.red,fontSize:14.0,fontWeight:FontWeight.bold));
    }
  }




}