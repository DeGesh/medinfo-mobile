
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';



class TextInputTheme{
  TextInputTheme._();

  static InputDecorationTheme textInputTheme = InputDecorationTheme(
    errorMaxLines: 1,
    prefixIconColor: Colors.black,
    suffixIconColor: Colors.black,
    labelStyle: GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0),
    hintStyle:  GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0) ,
    errorStyle:   GoogleFonts.nunitoSans(color:Colors.red,fontWeight:FontWeight.w400,fontSize:12.0),
    floatingLabelStyle:    GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0),
    border:const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(14.0),
      borderSide: BorderSide(width:1,color: Colors.grey,)),

      enabledBorder:  const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(14.0),
      borderSide: BorderSide(width:1,color: Colors.grey)),

      focusedBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(14.0),
      borderSide: BorderSide(width:1,color: Colors.grey)),

      errorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(14.0),
      borderSide: const BorderSide(width:1,color: Colors.red)),

      focusedErrorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(14.0),
      borderSide: const BorderSide(width:1,color: Colors.orange))
  );
}