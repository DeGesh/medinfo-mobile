import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ChatImage extends StatefulWidget {
  final String? imageurl;
  const ChatImage({super.key,required this.imageurl});

  @override
  State<ChatImage> createState() => _ChatImageState(imageurl);
}

class _ChatImageState extends State<ChatImage> {
  String? imageurl;
  _ChatImageState(this.imageurl);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(),
      body:SafeArea(
        child: CachedNetworkImage(
          imageUrl: imageurl!,
          imageBuilder:(context,image){
            return Container(
              height: MediaQuery.of(context).size.height * 0.8,
              width:double.maxFinite,
              margin: EdgeInsets.symmetric(vertical: MediaQuery.of(context).size.height * 0.05),
              decoration: BoxDecoration(
                image:DecorationImage(image:image)
              ),
            );
          }
          ),
      )
    );
  }
}