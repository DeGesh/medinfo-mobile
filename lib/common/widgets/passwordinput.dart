
import 'package:degesh/common/helpers/constants.dart';
import 'package:flutter/material.dart';

class PasswordInput extends StatefulWidget {
  final TextEditingController controller;
  final String? hintText;
  const PasswordInput({super.key,required this.controller,this.hintText});

  @override
  State<PasswordInput> createState() => _PasswordInputState(controller,hintText);
}

class _PasswordInputState extends State<PasswordInput> {
   TextEditingController? controller;
   String? hintText;
   _PasswordInputState(this.controller,this.hintText);
   bool showPassword = false;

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
        controller:controller,
        obscureText:!showPassword,
        style:TextStyle(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0,fontFamily: Constants().font),
        decoration:InputDecoration(
          suffixIcon: IconButton(
            onPressed: (){
              setState(() {
                showPassword = !showPassword;
              });
            },
            icon: showPassword == true ? const Icon(Icons.visibility,color:Colors.black,size:20.0) : const Icon(Icons.visibility_off,color:Colors.black,size:20.0),
          ),
          hintText:hintText,
          border:InputBorder.none,
          hintStyle: TextStyle(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0,fontFamily: Constants().font)
        )
      ),
    );
  }
}