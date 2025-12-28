import 'package:flutter/material.dart';

class SquareLoader extends StatelessWidget {
  final double height;
  final double width;
  const SquareLoader({super.key,required this.height,required this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width:width,
      decoration:BoxDecoration(
        color:Colors.black12,
        borderRadius: BorderRadius.circular(4.0),
      )
    );
  }
}