import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:flutter/material.dart';

class StaffMiniDisplay extends StatelessWidget {
  final AppUser staff;
  const StaffMiniDisplay({super.key,required this.staff});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SizedBox(
        width:MediaQuery.of(context).size.width * 0.2,
        child:staff.image != "no image" ?  
          
            CachedNetworkImage(
              imageUrl: staff.image,
              imageBuilder: (context,staffImage){
                return CircleAvatar(
                  radius:28.0,
                  backgroundImage: staffImage);
              },
              )
           
           : const CircleAvatar(child: Icon(Icons.person),)  
      ),

      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MediumText(text: staff.name.toUpperCase()),
          MediumText(text: staff.position)
        ],
      ),
      subtitle: SmallText(text: staff.email),
    );
  }
}