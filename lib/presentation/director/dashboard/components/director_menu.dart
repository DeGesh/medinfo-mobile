import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/auth/bloc/logout_bloc.dart';
import 'package:degesh/presentation/auth/bloc/logout_states.dart';
import 'package:degesh/presentation/auth/pages/login.dart';
import 'package:degesh/presentation/director/bookings/pages/organization_bookings.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/director/dashboard/pages/director_dashboard.dart';
import 'package:degesh/presentation/director/patients/pages/organization_patients.dart';
import 'package:degesh/presentation/director/settings/pages/organization_profile.dart';
import 'package:degesh/presentation/director/settings/pages/services.dart';
import 'package:degesh/presentation/director/staffs/pages/organization_staffs.dart';
import 'package:degesh/presentation/general/about.dart';
import 'package:degesh/presentation/general/feeds/pages/all_feeds.dart';
import 'package:degesh/presentation/general/support.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';


class DirectorMenu extends StatefulWidget {
  final String hiddenRoute;
  const DirectorMenu({super.key,required this.hiddenRoute});

  @override
  State<DirectorMenu> createState() => _DirectorMenuState(hiddenRoute);
}

class _DirectorMenuState extends State<DirectorMenu> {
   String? hiddenRoute;
   _DirectorMenuState(this.hiddenRoute);
   AppUser? user;



   @override
   void initState() {
    super.initState();
    setState(() {
      user = context.read<AuthBloc>().appUser;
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
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => DirectorDashboard(selectedIndex: 0)), (route) => false);
            },
            child: const ListTile(
              leading: Icon(Icons.dashboard),
              title: MediumText(text:"Dashboard"),
            ),
           ),


            hiddenRoute == "organization profile" ? const SizedBox() : GestureDetector(
            onTap:(){
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const OrganizationProfile()), (route) => false);
            },
            child: const ListTile(
              leading: Icon(Icons.home),
              title: MediumText(text:"Organization Profile"),
            ),
           ),

            context.read<DirectorDashboardBloc>().organizationData.status != "active" ? const SizedBox() : SizedBox(
            child:hiddenRoute == "staffs" ? const SizedBox() : GestureDetector(
            onTap:(){
              Navigator.pop(context);
            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const OrganizationStaffs()), (route) => false);
            },
            child: const ListTile(
              leading: Icon(Icons.person_2_sharp),
              title: MediumText(text:"Staff"),
            ),
           ),
            ),


           

             context.read<DirectorDashboardBloc>().organizationData.status != "active" ? const SizedBox() : SizedBox(
             child:hiddenRoute == "services" ? const SizedBox() : GestureDetector(
            onTap:(){
              Navigator.pop(context);
             Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const OrganizationServices()), (route) => false);
            },
            child: const ListTile(
              leading: Icon(Icons.room_service),
              title: MediumText(text:"Services"),
            ),
           ),
               ),

            context.read<DirectorDashboardBloc>().organizationData.status != "active" ? const SizedBox() : SizedBox(
           child: hiddenRoute == "patients" ? const SizedBox() : GestureDetector(
            onTap:(){
              Navigator.pop(context);
            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const OrganizationPatientRecords()), (route) => false);
            },
            child: const ListTile(
              leading: Icon(Icons.person_2_sharp),
              title: MediumText(text:"Patients"),
            ),
           ),
                ),


           context.read<DirectorDashboardBloc>().organizationData.status != "active" ? const SizedBox() : SizedBox(
           child: hiddenRoute == "bookings" ? const SizedBox() : GestureDetector(
            onTap:(){
            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const OrganizationBookings()), (route) => false);
            },
            child: const ListTile(
              leading: Icon(Icons.calendar_month),
              title: MediumText(text:"Bookings"),
            ),
           ),
               ),


             hiddenRoute == "chats" ? const SizedBox() : GestureDetector(
            onTap:(){
              //Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const UserChats()), (route) => false);
            },
            child: const ListTile(
              leading: Icon(Icons.chat),
              title: MediumText(text:"Messages"),
            ),
           ),


         context.read<DirectorDashboardBloc>().organizationData.status != "active" ? const SizedBox() :   SizedBox(
              child: hiddenRoute == "finance" ? const SizedBox() : GestureDetector(
              onTap:(){
               // Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const OrganizationFinances()), (route) => false);
              },
              child: const ListTile(
                leading: Icon(Icons.money),
                title: MediumText(text:"Finances"),
              ),
                         ),
            ),

           context.read<DirectorDashboardBloc>().organizationData.status != "active" ? const SizedBox() :  SizedBox(
               child: hiddenRoute == "Staff chats" ? const SizedBox() : GestureDetector(
                           onTap:(){
               // Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const StaffChats()), (route) => false);
                           },
                           child: const ListTile(
                leading: Icon(Icons.chat),
                title: MediumText(text:"Staff Chat"),
                           ),
                          ),
             ),

                context.read<DirectorDashboardBloc>().organizationData.status != "active" ? const SizedBox() : SizedBox(
             child:hiddenRoute == "packages" ? const SizedBox() : GestureDetector(
            onTap:(){
             // Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const OrganizationPackages()), (route) => false);
            },
            child: const ListTile(
              leading: Icon(Icons.card_travel),
              title: MediumText(text:"Packages"),
            ),
           ),
                ),


                    hiddenRoute == "ads" ? const SizedBox() : GestureDetector(
            onTap:(){
             // Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const AdsHome()), (route) => false);
            },
            child: const ListTile(
              leading: Icon(Icons.airplane_ticket),
              title: MediumText(text:"Advertisement Center"),
            ),
           ),


             hiddenRoute == "feeds" ? const SizedBox() : GestureDetector(
            onTap:(){
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const Feeds()), (route) => false);
            },
            child: const ListTile(
              leading: Icon(Icons.feed),
              title: MediumText(text:"Feeds"),
            ),
           ),


            hiddenRoute == " personal profile" ? const SizedBox() : GestureDetector(
            onTap:(){
            //  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const GeneralProfile()), (route) => false);
            },
            child: const ListTile(
              leading: Icon(Icons.person),
              title: MediumText(text:"My Profile"),
            ),
           ),

        
             GestureDetector(
            onTap:(){
              Navigator.push(context, MaterialPageRoute(builder:(context) => const Support()));
            },
            child: const ListTile(
              leading: Icon(Icons.support),
              title: MediumText(text:"Support"),
            ),
           ),



             GestureDetector(
            onTap:(){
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