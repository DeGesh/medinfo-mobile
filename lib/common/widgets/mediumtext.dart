import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MediumText extends StatelessWidget {
  final String text;
  const MediumText({super.key,required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(text,style:GoogleFonts.nunitoSans(fontSize:12.0,fontWeight:FontWeight.w800));
  }
}