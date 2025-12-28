import 'package:flutter/material.dart';

class CircularLoader extends StatelessWidget {
  final double radius;
  const CircularLoader({super.key,required this.radius});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.black12,
    );
  }
}