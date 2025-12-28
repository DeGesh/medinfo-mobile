
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


  
ElevatedButton BigButton(BuildContext context,{required String text,required Function pressed,required bool isLoading}){
  return ElevatedButton(
      style:ElevatedButton.styleFrom(
      elevation:0,
      foregroundColor:Colors.white,
      backgroundColor: Color(0xFF056e17),
      disabledForegroundColor: Colors.grey,
      disabledBackgroundColor:  Colors.grey,
      side:const BorderSide(color:Color(0xFF056e17)),
      padding:const EdgeInsets.symmetric(vertical: 14.0),
      textStyle: const TextStyle(color:Colors.white,fontWeight:FontWeight.w600,fontSize:16.0),
      shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0))
    ),
    onPressed:(){
      pressed();
    },
    child:isLoading == false ? Text(text,style:GoogleFonts.nunitoSans(color:Color(0xFFFFFFFF),fontSize:12.0,fontWeight:FontWeight.w600)) : ThemeHelper().buttonLoader()
  )
  
  
  
  
  /* Container(
    margin:EdgeInsets.only(top:10.0,bottom: 20.0),
    child: SizedBox(
      width:double.maxFinite,
      child: ElevatedButton(
        style:ElevatedButton.styleFrom(
          backgroundColor:Color(0xFF1850F8)
        ),
        onPressed:(){
          pressed();
        },
        child:isLoading == true ? Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ThemeHelper().buttonLoader(),
            const SizedBox(width:10.0),
            Text("processing...",style:const TextStyle(color:Color(0xFFFFFFFF),letterSpacing:1.0,fontWeight:FontWeight.w900,fontSize:15.0))

          ],
        ) : Text(text,style:const TextStyle(color:Color(0xFFFFFFFF),letterSpacing:1.0,fontWeight:FontWeight.w900,fontSize:14.0,fontFamily:"Poppins"))
      ),
    ),
  )*/;
}