import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_display.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/feed_card.dart';
import 'package:degesh/common/widgets/light_text.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/success_display.dart';
import 'package:degesh/common/widgets/user_circular_image.dart';
import 'package:degesh/common/widgets/user_mediumname.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/director/chats/userchat/pages/staff_personal_chat.dart';
import 'package:degesh/presentation/director/chats/userchat/pages/staff_user_chats.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_appbar_bloc.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/director/dashboard/components/director_menu.dart';
import 'package:degesh/presentation/director/dashboard/pages/director_notifications.dart';
import 'package:degesh/presentation/director/dashboard/states/director_dashboard_appbar_states.dart';
import 'package:degesh/presentation/director/dashboard/states/director_dashboard_states.dart';
import 'package:degesh/presentation/director/settings/pages/create_organization.dart';
import 'package:degesh/presentation/director/subscriptions/pages/subscriptions.dart';
import 'package:degesh/presentation/general/feeds/components/feed_loader.dart';
import 'package:degesh/presentation/general/feeds/pages/all_feeds.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';


class DirectorDashboardHome extends StatefulWidget {
  const DirectorDashboardHome({super.key});

  @override
  State<DirectorDashboardHome> createState() => _DirectorDashboardHomeState();
}

class _DirectorDashboardHomeState extends State<DirectorDashboardHome> {
AppUser? user;




@override
initState(){
  super.initState();
  setState(() {
    user = context.read<AuthBloc>().appUser;
  });
  final directorDashboardBloc = context.read<DirectorDashboardBloc>();
  final directroDashboardAppbarBloc = context.read<DirectorDashboardAppbarBloc>();
  directorDashboardBloc.getDashboardData(user!.uid);
 directroDashboardAppbarBloc.getAppBarData(user!.uid);
}





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        title: BlocBuilder<DirectorDashboardAppbarBloc,DirectorDashboardAppbarStates>(builder:(context,state){
          if(state is GetAppbarDataSuccess){
            return Row(
           mainAxisAlignment: MainAxisAlignment.end,
          children: [
           
            const SizedBox(width:20.0),
              GestureDetector(
                onTap:(){
                  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const StaffUserChats()), (route) => false);
                },
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(Icons.chat,size:20.0),
                state.unrepliedMessages == 0 ? const SizedBox() : Container(
                  decoration: const BoxDecoration(
                    shape:BoxShape.circle,
                    color:Colors.red,
                  ),
                  padding:const EdgeInsets.all(4),
                  child: LightText(text: "${state.unrepliedMessages}"),
                ),
              ],
            ),
          ),

          const SizedBox(width:25.0),

          GestureDetector(
              onTap:(){
                Navigator.push(context,MaterialPageRoute(builder:(context) => const DirectorNotifications()));
              },
            child: Stack(
              children: [
                Icon(Icons.notifications,size:20.0),
                state.pendingNotifications == 0 ? const SizedBox() : Container(
                  decoration: const BoxDecoration(
                    shape:BoxShape.circle,
                    color:Colors.red,
                  ),
                  padding:const EdgeInsets.all(4),
                  child: LightText(text: "${state.pendingNotifications}"),
                ),
              ],
            ),
          )
          ],
        );

          }else{
            return Row(
           mainAxisAlignment: MainAxisAlignment.end,
          children: [
           
            const SizedBox(width:20.0),
              GestureDetector(
                onTap:(){
                  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const StaffUserChats()), (route) => false);
                },
            child: Icon(Icons.chat,size:20.0),
          ),

          const SizedBox(width:25.0),

           GestureDetector(
              onTap:(){
                Navigator.push(context,MaterialPageRoute(builder:(context) => const DirectorNotifications()));
              },
            child: Icon(Icons.notifications,size:20.0),
          )
          ],
        );
          }
        }),
     
      ),
      
      drawer: const DirectorMenu(hiddenRoute: "dashboard"),
      body:SafeArea(
        child: ListView(
          children: [
            SizedBox(height:MediaQuery.of(context).size.height * 0.01),

            BlocBuilder<DirectorDashboardBloc,DirectorDashboardStates>(builder:(context,state){
              if(state is GettingDirectorData){
                return FeedLoader();
              }else if(state is NotRegistered){
                return Column(
                  children: [
                    ErrorDisplay(message: state.message),
                    ThemeHelper().gap(context, 0.01),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                         ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Constants().primaryBackground),
                          onPressed: (){
                          Navigator.push(context,MaterialPageRoute(builder:(context) => const CreateOrganization()));
                        }, child: const LightText(text: "Create Profile"))
                      ],
                    )
                  ],
                );
              }else if(state is GetDirectorDataError){
                return ErrorPage(message: state.message);
              }else if(state is Registered){
                return SuccessDisplay(message:state.message);
              }else if(state is Confirmed){
                return Column(
                      children: [
                        SuccessDisplay(message: "Your Details have been validated and confirmed, please go ahead to subscribe to one of our packages"),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Constants().primaryBackground),
                          onPressed: (){
                          Navigator.push(context,MaterialPageRoute(builder:(context) => const Subscriptions()));
                        }, child: const LightText(text: "Subscribe"))
                      ],
                    );
              }else if(state is Active){
                return Column(
                  children: [
                      Padding(
              padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text("Hi,",style:GoogleFonts.nunitoSans(fontWeight: FontWeight.w600,fontSize:16.0)),
                      Text("${user!.title} ${user!.name}",style:GoogleFonts.nunitoSans(fontWeight: FontWeight.w600,fontSize:16.0))
                    ],
                  ),
                      
                CachedNetworkImage(
                    imageUrl: state.organization.logo,
                    imageBuilder: (context,organizationLogo){
                      return Container(
                        width:MediaQuery.of(context).size.width * 0.2,
                        height: 50.0,
                        padding: const EdgeInsets.all(6),
                      decoration:BoxDecoration(
                        border:Border.all(color:Constants().primaryBackground,width:2.0),
                        shape:BoxShape.circle,
                        image:DecorationImage(image:organizationLogo,fit:BoxFit.cover)
                      )
                    );
                    },
                  ),
                      
                ],
              ),
            ),


            //total Bookings

            //end of total Bookings


            //total staffs

            //end of total Staffs


            //wallet balance

            //end of wallet balance



            ThemeHelper().gap(context, 0.02),


          state.totalBookings  == 0 ? const SizedBox() : Padding(
          padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
          child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const MediumText(text: "Latest Bookings"),
          
                    TextButton(
                                    onPressed: () {
                  // Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const OrganizationBookings()), (route)=> false);
                                    },
                                    child: Text("View All",
                                        style: TextStyle(
                                            color:
                                                Constants().primaryBackground,
                                            fontWeight: FontWeight.w800,
                                            fontSize: 12.0,
                                            fontFamily: Constants().font))),
          
          
          
             
                ],
              ),
        ),

        ThemeHelper().gap(context, 0.02),


        state.recentBookings.isEmpty ? const SizedBox() : Padding(
              padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
              child: Column(
                children: state.recentBookings.map((booking){
                  return GestureDetector(
                            onTap:(){
                             // Navigator.push(context,MaterialPageRoute(builder:(context) => OrganizationBookedDetails(booking: booking)));
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 10.0),
                              decoration:ThemeHelper().containerDecoration3(),
                              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                              child: ListTile(
                                leading: SizedBox(
                                  width:MediaQuery.of(context).size.width * 0.15,
                                  child:booking.staffId == ""  ? const SizedBox() :  UserCircularImage(id:booking.staffId)
                                ),
                                title:booking.staffId == "" ? MediumText(text:"No staff Assigned") :UserMediumName(id:booking.staffId),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                       booking.specialization == "" ? SmallText(text: state.organization.specialization) : SmallText(text: booking.specialization)
                                      ],
                                    ),
                      
                                     Row(
                                      children: [
                                        const MediumText(text: "Booked By :"),
                                       
                                      ],
                                     ),
                      
                                     Row(
                                      children: [
                                         UserMediumName(id:booking.userId)
                                      ],
                                     ),
                      
                      
                      
                      
                                      MediumText(text: "Date : ${booking.date}") ,
                                    booking.status == "pending" ? Row(
                                      children: [
                                       const SmallText(text: "status"),
                                        const SizedBox(width:10.0),
                                        Text("Pending",style:GoogleFonts.nunitoSans(color:Colors.red,fontWeight:FontWeight.bold,fontSize:10.0))
                                      ],
                                    ) : Row(
                                      children: [
                                               SmallText(text: "status"),
                                        const SizedBox(width:10.0),
                                        Text(booking.status,style:GoogleFonts.nunitoSans(color:Colors.green,fontWeight:FontWeight.bold,fontSize:10.0))
                                      ],
                                    )
                                  ],
                                ),
                                //trailing: booking["created"] == null ? MediumText(text: DateTime.now().toString()) : MediumText(text: DateTime.fromMillisecondsSinceEpoch(booking["created"] * 1000).toString()),
                              ),
                            ),
                          );
                }).toList(),
              ),
            )
                  ],
                );

              }else return const SizedBox();
            } ),


//feed content

  ThemeHelper().gap(context, 0.02),

      //feeds
      BlocBuilder<DirectorDashboardAppbarBloc,DirectorDashboardAppbarStates>(builder: (context,state){
        if(state is GetAppbarDataSuccess){
        if(state.recentFeeds.isEmpty){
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
                        children: state.recentFeeds.map((feed){
                          return FeedCard(feed: feed);
                        }).toList(),
                      )
              ],
            ),
          );
        }
        }else if(state is GettingAppbarData){
          return Column(
            children: [
              FeedLoader(),
              FeedLoader(),
              FeedLoader()
            ],
          );
        } else{
          return const SizedBox();
        }
      }),


      //feeds

      ThemeHelper().gap(context, 0.04)
        
                ],
              ),
            ),
        
        
          
        
            
        
        
                 
        
        
        
        
        
        
        
        
        
      
        
            
        
           
        
            
        
        
           
        
        
        

    );
  }
}