
import 'package:degesh/common/helpers/constants.dart';
import 'package:flutter/material.dart';

class FlatInput extends StatefulWidget {
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final String? hintText;
  const FlatInput({super.key,required this.controller,this.hintText,this.keyboardType});

  @override
  State<FlatInput> createState() => _FlatInputState(controller,hintText,keyboardType);
}

class _FlatInputState extends State<FlatInput> {
  TextEditingController? controller;
  String? hintText;
  TextInputType? keyboardType;
  _FlatInputState(this.controller,this.hintText,this.keyboardType);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      style:TextStyle(color:Colors.black,fontWeight:FontWeight.w900,fontSize:13.0,fontFamily: Constants().font),
      decoration:InputDecoration(
        hintText:hintText,
        hintStyle: TextStyle(color:Colors.grey,fontWeight:FontWeight.w900,fontSize:13.0,fontFamily: Constants().font)
      )
    );
  }
}