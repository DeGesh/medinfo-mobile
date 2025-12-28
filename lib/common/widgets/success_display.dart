
import 'package:degesh/common/helpers/constants.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SuccessDisplay extends StatefulWidget {
  final String? message;
  const SuccessDisplay({super.key,required this.message});

  @override
  State<SuccessDisplay> createState() => _SuccessDisplayState(message);
}

class _SuccessDisplayState extends State<SuccessDisplay>{
 String? message;
 _SuccessDisplayState(this.message);


  @override
  Widget build(BuildContext context) {
    return Container(
       margin: EdgeInsets.symmetric(vertical: 20.0,horizontal: MediaQuery.of(context).size.width * 0.04),
      padding:const EdgeInsets.symmetric(horizontal: 15.0,vertical: 20.0),
      decoration:BoxDecoration(
        borderRadius:BorderRadius.circular(15.0),
        color:Colors.green,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(message!,style:GoogleFonts.nunitoSans(fontSize:12.0,fontWeight:FontWeight.w900,color:Color(0xFFFFFFFF))),
          )
        ],
      ),
    );
  }
}