
import 'package:degesh/common/helpers/constants.dart';
import 'package:flutter/material.dart';

class BackgroundText extends StatelessWidget {
  final String text;
  const BackgroundText({super.key,required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(text,style:TextStyle(fontSize:12.0,fontWeight:FontWeight.w600,fontFamily:"Poppins",color:Constants().primaryBackground));
  }
}