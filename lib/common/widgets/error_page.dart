import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:flutter/material.dart';

class ErrorPage extends StatelessWidget {
  final String message;
  const ErrorPage({super.key,required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03,vertical: 20.0),
                 child: Row(
                  children: [
                    Expanded(child: MediumText(text: message))
                  ],
                 ),
                 );
  }
}