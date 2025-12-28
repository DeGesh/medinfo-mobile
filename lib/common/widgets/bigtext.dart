import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BigText extends StatelessWidget {
  final String text;
  const BigText({super.key,required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(text,style:GoogleFonts.nunitoSans(fontSize:16,fontWeight:FontWeight.w700));
  }
}