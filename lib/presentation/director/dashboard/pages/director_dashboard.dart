import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/presentation/director/dashboard/pages/director_dashboard_home.dart';
import 'package:degesh/presentation/general/feeds/pages/all_feeds.dart';
import 'package:flutter/material.dart';

class DirectorDashboard extends StatefulWidget {
  final int selectedIndex;
  const DirectorDashboard({super.key,required this.selectedIndex});

  @override
  State<DirectorDashboard> createState() => _DirectorDashboardState(selectedIndex);
}

class _DirectorDashboardState extends State<DirectorDashboard> {
  int? selectedIndex;
_DirectorDashboardState(this.selectedIndex);
List pages = [
  DirectorDashboardHome(),
 // UserBookings(),
//  PersonnelChats(),
  Feeds()
];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:pages[selectedIndex!],
       bottomNavigationBar: BottomNavigationBar(
        iconSize: 28,
         showSelectedLabels: true,
         showUnselectedLabels: true,
        selectedLabelStyle: TextStyle(color:Constants().primaryBackground,fontWeight:FontWeight.bold),
        unselectedLabelStyle: TextStyle(color:Colors.grey,fontWeight:FontWeight.bold),
        type: BottomNavigationBarType.fixed,
        currentIndex: selectedIndex!,
        onTap: (index){
          setState(() {
            selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Image(image:AssetImage(AppImages.homeIcon),width:25.0),label: "Home"),
           BottomNavigationBarItem(icon: Image(image:AssetImage(AppImages.bookingIcon),width:25.0),label: "Bookings"),
            BottomNavigationBarItem(icon: Image(image:AssetImage(AppImages.chatIcon),width:25.0),label: "Chat"),
             BottomNavigationBarItem(icon: Image(image:AssetImage(AppImages.feedIcon),width:25.0),label: "Feeds"),
        
        
        ]
        )
    );
  }
}