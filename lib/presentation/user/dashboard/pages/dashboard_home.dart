import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/feed_card.dart';
import 'package:degesh/common/widgets/light_text.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/providers_card.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/general/about.dart';
import 'package:degesh/presentation/general/feeds/pages/all_feeds.dart';
import 'package:degesh/presentation/general/profile/pages/user_profile.dart';
import 'package:degesh/presentation/user/chat/pages/personnel_chats.dart';
import 'package:degesh/presentation/user/dashboard/blocs/user_dashboard_bloc.dart';
import 'package:degesh/presentation/user/dashboard/blocs/user_dashboard_states.dart';
import 'package:degesh/presentation/user/dashboard/components/user_menu.dart';
import 'package:degesh/presentation/user/dashboard/pages/dashboard.dart';
import 'package:degesh/presentation/user/dashboard/pages/user_notifications.dart';
import 'package:degesh/presentation/user/records/pages/medical_information_home.dart';
import 'package:degesh/presentation/user/serviceproviders/pages/service_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardHome extends StatefulWidget {
  const DashboardHome({super.key});

  @override
  State<DashboardHome> createState() => _DashboardHomeState();
}

class _DashboardHomeState extends State<DashboardHome> {
  AppUser? appUser;
  
  @override
  void initState() {
     final authBloc = context.read<AuthBloc>();
     final userDashboardBloc = context.read<UserDashboardBloc>(); 
     setState(() {
       appUser = authBloc.appUser;
     });
     userDashboardBloc.getDashboardData(appUser!);
    super.initState();
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const PersonnelChats()),
                  (route) => false);
            },
            child: BlocBuilder<UserDashboardBloc,UserDashboardStates>(
              builder: (context,state){
                if(state is PageLoaded){
                return Stack(
                  alignment: Alignment.center,
              children: [
                Icon(Icons.chat,
                    size: 20.0),
                  state.unreadMessages == 0
                    ? const SizedBox()
                    : Container(
                        margin: const EdgeInsets.only(top: 10.0, left: 6.0),
                        padding: const EdgeInsets.all(4.0),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.red,
                        ),
                        child: Text("${state.unreadMessages}",
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFFFFFFF)))),
              ],
            );
                }else{
                  return  Icon(Icons.chat,
                    size: 20.0);
                }
              }
              ),
          ),

           const SizedBox(width: 20.0),
          GestureDetector(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
              builder: (context) => const UserNotifications()));
            },
            child: BlocBuilder<UserDashboardBloc,UserDashboardStates>(builder: (context,state){
              if(state is PageLoaded){
              return  Stack(
                alignment: Alignment.center,
              children: [
                Icon(Icons.notifications,
                    size: 20.0),
                  state.pendingNotifications == 0 ? const SizedBox() :  Container(
                              margin:
                                  const EdgeInsets.only(left: 6.0),
                              padding: const EdgeInsets.all(4.0),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.red,
                              ),
                              child: Text("${state.pendingNotifications}",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFFFFFFF))))
              ],
            );
              }else{
                return Icon(Icons.notifications,size: 20.0);
              }
            }),
          ),


            const SizedBox(width: 40.0),
        ],
      ),
      drawer: UserMenu(hiddenRoute: "dashboard"),



       body:SafeArea(
        child:ListView(
          children:[
             ThemeHelper().gap(context, 0.01),
            Container(
              padding: EdgeInsets.symmetric(
               horizontal: MediaQuery.of(context).size.width * 0.04),
              child: Row(
                children: [
                  Text("Hi ${appUser!.title} ${appUser!.name}",
                      style: GoogleFonts.nunitoSans(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w800,
                          ))
                ],
              ),
            ),

      //dashboard card
       Container(
              padding:
                  ThemeHelper().widgetPadding(horizontal: 20.0, vertical: 20.0),
              margin: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width * 0.04,
                  vertical: 20.0),
              // height:MediaQuery.of(context).size.height * 0.2,
              width: double.maxFinite,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15.0),
                  gradient: LinearGradient(
                      colors: [Constants().primaryBackground, Colors.green],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight)),

              child: Column(
                children: [
                  //top row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CachedNetworkImage(
                            imageUrl: appUser!.image,
                            imageBuilder: (context, userImage) {
                              return SizedBox(
                                  child: CircleAvatar(
                                radius: 30.0,
                                backgroundImage: userImage,
                              ));
                            },
                          ),
                          const SizedBox(width: 10.0),
                          Column(
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.location_history,
                                      color: Colors.white),
                                  LightText(text: appUser!.country),
                                ],
                              ),
                              LightText(text: appUser!.city)
                            ],
                          )
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => UserProfile(user:appUser!)),
                              (route) => false);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Constants().primaryBackground),
                          child:
                              const Icon(Icons.settings, color: Colors.white),
                        ),
                      )
                    ],
                  ),

                  //end of top row

                  ThemeHelper().gap(context, 0.01),
                 
                ],
              ),
            ),


      //end of dashboard card


      Padding(
        padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03,vertical: 20.0),
        
        child: Column(
          children: [
            Row(
              children: [
                MediumText(text: "Quick Actions")
              ],
            ),
            ThemeHelper().gap(context,0.03),
            Row(
              mainAxisAlignment:MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap:(){
                    Navigator.pushAndRemoveUntil(context,MaterialPageRoute(builder:(context) => UserDashboard(selectedIndex:1)),(route) => false);
                  },
                  child: Container(
                    padding: EdgeInsets.all(10.0),
                    decoration:BoxDecoration(
                      color:Color(0xFFFFFFFF),
                      borderRadius:BorderRadius.circular(5.0),
                      boxShadow: [
                        BoxShadow(color:Colors.black12,offset: Offset(0, 3),blurRadius: 2),
                        BoxShadow(color:Colors.black12,offset: Offset(3,0),blurRadius: 2)
                      ]
                    ),
                    child: Column(
                      children: [
                        Image(image:AssetImage(AppImages.bookingIcon),width:30.0),
                        const SizedBox(height:10.0),
                        Center(child: MediumText(text: "Bookings"))
                      ],
                    ),
                  ),
                ),
            
            
            
            
                 GestureDetector(
                  onTap:(){
                    Navigator.pushAndRemoveUntil(context,MaterialPageRoute(builder:(context) => MedicalInformationHome()),(route) => false);
                  },
                  child: Container(
                    padding: EdgeInsets.all(10.0),
                    decoration:BoxDecoration(
                      color:Color(0xFFFFFFFF),
                      borderRadius:BorderRadius.circular(5.0),
                      boxShadow: [
                        BoxShadow(color:Colors.black12,offset: Offset(0, 3),blurRadius: 2),
                        BoxShadow(color:Colors.black12,offset: Offset(3,0),blurRadius: 2)
                      ]
                    ),
                    child: Column(
                      children: [
                        Image(image:AssetImage(AppImages.bloodPressureIcon),width:30.0),
                        const SizedBox(height:10.0),
                        Center(child: MediumText(text: "Med Info"))
                      ],
                    ),
                  ),
                ),
            
            
                 GestureDetector(
                  onTap:(){
                    Navigator.pushAndRemoveUntil(context,MaterialPageRoute(builder:(context) => UserServiceProviders() ),(route) => false);
                  },
                  child: Container(
                    padding: EdgeInsets.all(10.0),
                    decoration:BoxDecoration(
                      color:Color(0xFFFFFFFF),
                      borderRadius:BorderRadius.circular(5.0),
                      boxShadow: [
                        BoxShadow(color:Colors.black12,offset: Offset(0, 3),blurRadius: 2),
                        BoxShadow(color:Colors.black12,offset: Offset(3,0),blurRadius: 2)
                      ]
                    ),
                    child: Column(
                      children: [
                        Image(image:AssetImage("assets/images/doctor1.png"),width:30.0),
                        const SizedBox(height:10.0),
                        Center(child: MediumText(text: "Providers"))
                      ],
                    ),
                  ),
                ),
            
            
                 GestureDetector(
                  onTap:(){
                    Navigator.push(context,MaterialPageRoute(builder:(context) => About()));
                  },
                  child: Container(
                    padding: EdgeInsets.all(10.0),
                    decoration:BoxDecoration(
                      color:Color(0xFFFFFFFF),
                      borderRadius:BorderRadius.circular(5.0),
                      boxShadow: [
                        BoxShadow(color:Colors.black12,offset: Offset(0, 3),blurRadius: 2),
                        BoxShadow(color:Colors.black12,offset: Offset(3,0),blurRadius: 2)
                      ]
                    ),
                    child: Column(
                      children: [
                        Image(image:AssetImage(AppImages.appLogo),width:30.0),
                        const SizedBox(height:10.0),
                        Center(child: MediumText(text: "About"))
                      ],
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),




      // providers 
       BlocBuilder<UserDashboardBloc,UserDashboardStates>(builder: (context,state){
        if(state is PageLoaded){
          if(state.serviceProviders.isEmpty){
            return const SizedBox();
          }else{
            return Column(
              children: [
               Padding(
                 padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03),
                 child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                          const MediumText(text: "Top Service providers"),
                           TextButton(
                            onPressed: () {
                          // Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => Hospitals()),(route) => false);
                               },
                              child: Text("View All", style: GoogleFonts.nunitoSans(fontSize: 12.0,fontWeight: FontWeight.w600)))
                 ],
               ),
               ),

              

               Column(
                children: state.serviceProviders.map((provider){
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03),
                    child: ProvidersCard(provider: provider),
                    );
                }).toList(),
               )
                
              ],
            );
          }
        }else if(state is PageLoadingError){
         return SizedBox(
             child: Text(state.message)
          );
        }
        else{
          return SizedBox(
             child: Column(
               children: [
                ThemeHelper().gap(context,0.2),
                 ThemeHelper().pageLoader(),
               ],
             )
          );
        }
       }),
      //end of providers



      ThemeHelper().gap(context, 0.02),

      //feeds
      BlocBuilder<UserDashboardBloc,UserDashboardStates>(builder: (context,state){
        if(state is PageLoaded){
        if(state.feeds.isEmpty){
          return const SizedBox();
        }else{
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03),
            child: Column(
              children: [
                   Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const MediumText(text: "Latest Feeds"),
                                TextButton(
                                    onPressed: () {
                                      Navigator.pushAndRemoveUntil(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  const Feeds()),
                                          (route) => false);
                                    },
                                    child: Text("View All",
                                        style: GoogleFonts.nunitoSans(
                                            color:
                                                Constants().primaryBackground,
                                            fontWeight: FontWeight.w800,
                                            fontSize: 12.0,
                                            )))
                              ],
                            ),

                      Column(
                        children: state.feeds.map((feed){
                          return FeedCard(feed: feed);
                        }).toList(),
                      )
              ],
            ),
          );
        }
        }else{
          return const SizedBox();
        }
      }),


      //feeds

      ThemeHelper().gap(context, 0.04)






          ]
        )

       )
    );
  }
}