
import 'package:degesh/common/helpers/constants.dart';
import 'package:flutter/material.dart';

class ModalTop extends StatelessWidget {
  const ModalTop({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height:5,
          width:MediaQuery.of(context).size.width * 0.5,
          decoration: BoxDecoration(
            color:Constants().primaryBackground,
            borderRadius:BorderRadius.circular(20.0)
          ),
        )
      ],
    );
  }
}