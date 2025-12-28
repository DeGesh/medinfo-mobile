import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LightText extends StatelessWidget {
  final String text;
  const LightText({super.key,required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(text,style:GoogleFonts.nunitoSans(fontSize:14.0,fontWeight:FontWeight.bold,color:Color(0xFFFFFFFF)));
  }
}