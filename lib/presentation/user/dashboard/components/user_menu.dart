import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/auth/bloc/logout_bloc.dart';
import 'package:degesh/presentation/auth/bloc/logout_states.dart';
import 'package:degesh/presentation/auth/pages/login.dart';
import 'package:degesh/presentation/general/about.dart';
import 'package:degesh/presentation/general/feeds/pages/all_feeds.dart';
import 'package:degesh/presentation/general/profile/pages/user_profile.dart';
import 'package:degesh/presentation/general/support.dart';
import 'package:degesh/presentation/user/booking/pages/user_bookings.dart';
import 'package:degesh/presentation/user/dashboard/pages/dashboard.dart';
import 'package:degesh/presentation/user/dashboard/pages/dashboard_home.dart';
import 'package:degesh/presentation/user/records/pages/consent.dart';
import 'package:degesh/presentation/user/records/pages/medical_information_home.dart';
import 'package:degesh/presentation/user/serviceproviders/pages/service_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class UserMenu extends StatefulWidget {
  final String hiddenRoute;
  const UserMenu({super.key,required this.hiddenRoute});

  @override
  State<UserMenu> createState() => _UserMenuState(hiddenRoute);
}

class _UserMenuState extends State<UserMenu> {
   String? hiddenRoute;
   _UserMenuState(this.hiddenRoute);
   AppUser? user;
 


   @override
   void initState() {
    super.initState();
    final authBloc = context.read<AuthBloc>();
    setState(() {
      user = authBloc.appUser;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          UserAccountsDrawerHeader(
              decoration: BoxDecoration(
            color: Constants().primaryBackground
           ),
            currentAccountPicture: CachedNetworkImage(
              imageUrl: user!.image,
              imageBuilder: (context,ImageProvider){
                return CircleAvatar(radius:20.0,backgroundImage: ImageProvider,);
              },
              ),
          accountName: MediumText(text: user!.name), accountEmail: MediumText(text: user!.email)),
           const SizedBox(height:20.0),

        

            hiddenRoute == "dashboard" ? const SizedBox() : GestureDetector(
            onTap:(){
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => UserDashboard(selectedIndex: 0)), (route) => false);
            },
            child: const ListTile(
              leading: Icon(Icons.dashboard),
              title: MediumText(text:"Dashboard"),
            ),
           ),




             hiddenRoute == "personal profile" ? const SizedBox() : GestureDetector(
            onTap:(){
              Navigator.pop(context);
             Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => UserProfile(user:user!)), (route) => false);
            },
            child: const ListTile(
              leading: Icon(Icons.person),
              title: MediumText(text:"Profile"),
            ),
           ),


              hiddenRoute == "consent" ? const SizedBox() : GestureDetector(
            onTap:(){
            Navigator.pop(context);
             Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const UserConsents()), (route) => false);
            },
            child: const ListTile(
              leading: Icon(Icons.check),
              title: MediumText(text:"Consents"),
            ),
           ),


             hiddenRoute == "medical information" ? const SizedBox() : GestureDetector(
            onTap:(){
              Navigator.pop(context);
             Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const MedicalInformationHome()), (route) => false);
            },
            child: const ListTile(
              leading: Icon(Icons.medical_information),
              title: MediumText(text:"Medical Information"),
            ),
           ),


          



             hiddenRoute == "bookings" ? const SizedBox() : GestureDetector(
            onTap:(){
            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => UserDashboard(selectedIndex: 1)), (route) => false);
            },
            child: const ListTile(
              leading: Icon(Icons.calendar_month),
              title: MediumText(text:"Booking"),
            ),
           ),

            hiddenRoute == "chats" ? const SizedBox() : GestureDetector(
            onTap:(){
             Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => UserDashboard(selectedIndex: 2)), (route) => false);
            },
            child: const ListTile(
              leading: Icon(Icons.chat),
              title: MediumText(text:"Messages"),
            ),
           ),


             hiddenRoute == "feeds" ? const SizedBox() : GestureDetector(
            onTap:(){
              Navigator.pop(context);
             Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => UserDashboard(selectedIndex: 3)), (route) => false);
            },
            child: const ListTile(
              leading: Icon(Icons.feed),
              title: MediumText(text:"Feeds"),
            ),
           ),







           

             hiddenRoute == "hospitals" ? const SizedBox() : GestureDetector(
            onTap:(){
             Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const UserServiceProviders()), (route) => false);
            },
            child: const ListTile(
              leading: Icon(Icons.local_hospital),
              title: MediumText(text:"Service Providers"),
            ),
           ),


             GestureDetector(
            onTap:(){
              Navigator.pop(context);
             Navigator.push(context, MaterialPageRoute(builder:(context) => const Support()));
            },
            child: const ListTile(
              leading: Icon(Icons.support),
              title: MediumText(text:"Support"),
            ),
           ),



             GestureDetector(
            onTap:(){
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder:(context) => const About()));
            },
            child: const ListTile(
              leading: Icon(Icons.history),
              title: MediumText(text:"About Medinfo"),
            ),
           ),


          
           
          BlocConsumer<LogoutBloc,LogoutStates>(
            builder:(context,state){
              if(state is LoggingOut){
                return   GestureDetector(
            onTap:() async{
            },
            child:  ListTile(
              leading: Icon(Icons.logout,color:Colors.red,size: 18,),
              title: Text("Logging out",style:GoogleFonts.nunitoSans(fontWeight:FontWeight.bold,color:Colors.red,fontSize: 12.0)),
            ),
           );
              }else{
                return   GestureDetector(
            onTap:() async{
             final logoutBloc = context.read<LogoutBloc>();
             logoutBloc.logout();
         
            },
            child:  ListTile(
              leading: Icon(Icons.logout,color:Colors.red,size: 18,),
              title: Text("Logout",style:GoogleFonts.nunitoSans(fontWeight:FontWeight.bold,color:Colors.red,fontSize: 12.0)),
            ),
           );
              }
            }, 
            listener: (context,state){
              if(state is LogoutError){
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
              }else if(state is LogoutSuccess){
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const Login()), (route) => false);
              }
            }),
        ],
      ),
    );
  }
}

class GeneralProfile {
  const GeneralProfile();
}