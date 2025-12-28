
import 'package:degesh/common/helpers/constants.dart';
import 'package:flutter/material.dart';

class NormalInput extends StatefulWidget {
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final String? hintText;
  const NormalInput({super.key,required this.controller,this.hintText,this.keyboardType});

  @override
  State<NormalInput> createState() => _NormalInputState(controller,hintText,keyboardType);
}

class _NormalInputState extends State<NormalInput> {
  TextEditingController? controller;
  String? hintText;
  TextInputType? keyboardType;
  _NormalInputState(this.controller,this.hintText,this.keyboardType);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:const EdgeInsets.only(bottom:35.0,top:10.0),
      padding:const EdgeInsets.only(left:10.0,right:10.0),
       decoration:BoxDecoration(
        borderRadius:BorderRadius.circular(20.0),
        border:Border.all(
          color:Colors.grey,width:1.0
        ),
        color:Colors.black12
       ),
      child: TextFormField(
        controller: controller,
        style:TextStyle(color:Colors.black,fontWeight:FontWeight.w500,fontSize:12.0,fontFamily: Constants().font),
        decoration:InputDecoration(
          hintText:hintText,
          border:InputBorder.none,
          hintStyle: TextStyle(color:Colors.black,fontWeight:FontWeight.w500,fontSize:12.0,fontFamily: Constants().font)
        )
      ),
    );
  }
}