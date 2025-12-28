import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/feed_card.dart';
import 'package:degesh/common/widgets/light_text.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/feed.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/general/feeds/bloc/delete_feed_bloc.dart';
import 'package:degesh/presentation/general/feeds/bloc/feed_bloc.dart';
import 'package:degesh/presentation/general/feeds/components/feed_loader.dart';
import 'package:degesh/presentation/general/feeds/pages/create_feed.dart';
import 'package:degesh/presentation/general/feeds/states.dart/delete_feed_states.dart';
import 'package:degesh/presentation/general/feeds/states.dart/feed_states.dart';
import 'package:degesh/presentation/user/dashboard/components/user_menu.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class Feeds extends StatefulWidget {
  const Feeds({super.key});

  @override
  State<Feeds> createState() => _FeedsState();
}

class _FeedsState extends State<Feeds> {
AppUser? user;
Feed? activeFeed;
int? activeFeedIndex;



confirmDelete() async{
await showDialog(context: context, 
  builder: (BuildContext context){
   return StatefulBuilder(builder: (BuildContext context,setstate){
      return AlertDialog(
      title: MediumText(text:"Confirm Delete"),
      content:Text("Are you sure you want to delete this feed"),
      actions: [
      BlocConsumer<DeleteFeedBloc,DeleteFeedStates>(
        builder: (context,state){
          if(state is DeletingFeed){
            return  TextButton(onPressed: () async{}, child:Text("Deleting...",style:GoogleFonts.nunitoSans(color:Colors.red,fontSize:12.0,fontWeight:FontWeight.w500)));
          }else{
            return  TextButton(onPressed: () async{
              final deleteFeedBloc = context.read<DeleteFeedBloc>();
              deleteFeedBloc.deleteFeed(activeFeed!,activeFeedIndex!);
            }, child:Text("Delete",style:GoogleFonts.nunitoSans(color:Colors.red,fontWeight:FontWeight.w500,fontSize:13.0)));
          }
        }, 
        listener: (context,state) async{
          if(state is DeleteFeedError){
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
          }else if(state is DeleteFeedSuccess){
           final feedBloc = context.read<FeedBloc>();
          await feedBloc.removeFeed(state.indexOfFeed);
            setstate((){
              activeFeed = null;
              activeFeedIndex = null;
            });

            Navigator.pop(context);
          }
        }) ,
        TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text("Cancel",style:GoogleFonts.nunitoSans(color:Colors.green,fontWeight:FontWeight.w500,fontSize:13.0)))
      ],
    );
   });
  }
  );
  setState((){});
}






@override
void initState() {
    super.initState();
    final authBloc = context.read<AuthBloc>();
    final feedBloc = context.read<FeedBloc>();
    setState(() {
      user = authBloc.appUser;
    });
    feedBloc.getFeeds();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
    
      appBar:AppBar(
  
      title: const MediumText(text: "Feeds"),
      centerTitle:  true,
      actions: [
        GestureDetector(
          onTap: (){
             Navigator.push(context,MaterialPageRoute(builder:(context) => const CreateFeed()));
          },
          child: Padding(
            padding: EdgeInsets.only(right:MediaQuery.of(context).size.width * 0.03),
            child: Image(image:AssetImage(AppImages.addIcon),width:25.0),
          ),
        )
      ],
      ),
      drawer:UserMenu(hiddenRoute: "feeds")/*user!.usertype == "Organization" ? const DirectorMenu(hiddenRoute: "feeds") : SizedBox(
        child: provider.userType == "Staff" ? const StaffMenu(hiddenRoute: "feeds") : SizedBox(child: 
        provider.userType == "Cordinator" ? CordinatorMenu(hiddenRoute: "feeds") : const UserMenu(hiddenRoute: "feeds")
        ) ,
      )*/,
      body:SafeArea(
        child: Container(
          padding:EdgeInsets.symmetric(vertical: 5.0,horizontal: MediaQuery.of(context).size.width * 0.03),
          child:BlocBuilder<FeedBloc,FeedStates>(
            builder:(context,state){
              if(state is GettingFeeds){
                return ListView.builder(
                  itemCount: 4,
                  itemBuilder: (context,index){
                    return FeedLoader();
                  });
              }else if(state is GetFeedError){
                return ErrorPage(message: state.message);
              }else if(state is GetFeedSuccess){
                return ListView.builder(
                itemCount:state.feeds.length,
                itemBuilder: (context,index){
                  final Feed feed = state.feeds[index];
                   if((index + 1)% 3 == 0){
                    //ads
                    return StreamBuilder(
                      stream:FirebaseFirestore.instance.collection("ads").snapshots(),
                      builder:(context,AsyncSnapshot<QuerySnapshot>ads){
                        if(ads.hasData){
                          if(ads.data!.docs.isEmpty){
                            return const SizedBox();
                          }else{
                            DocumentSnapshot advert = ads.data!.docs[0];
                            if(advert["ads_type"] == "website"){
                              return GestureDetector(
                                onTap:(){
                                  launchUrl(Uri.parse(advert["link"]));
                                },
                                child: Container(
                                  decoration: ThemeHelper().containerDecoration3(),
                                  padding: ThemeHelper().widgetPadding(horizontal: 10.0, vertical:10.0),
                                  margin:EdgeInsets.symmetric(vertical: 10.0),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          Icon(Icons.verified),
                                          const SizedBox(width:5.0),
                                          Container(
                                            padding:EdgeInsets.all(4.0),
                                            decoration: BoxDecoration(
                                              color:Colors.blueAccent,
                                              borderRadius:BorderRadius.circular(4.0)
                                            ),
                                            child: LightText(text: "Ad"))
                                        ],
                                      ),
                                  
                                      Row(
                                        children: [
                                          Expanded(child: MediumText(text: "${advert["description"]}"))
                                        ],
                                      ),
                                      const SizedBox(
                                        height:10.0
                                      ),
                                  
                                      CachedNetworkImage(imageUrl: advert["banner"],
                                      imageBuilder: (context,banner){
                                        return Container(
                                          height:MediaQuery.of(context).size.height * 0.25,
                                          width:double.maxFinite,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(10.0),
                                            image:DecorationImage(image: banner,fit:BoxFit.cover)
                                          ),
                                        );
                                      },
                                      ),
                                  
                                     const SizedBox(height:10.0),
                                     Row(
                                      children: [
                                        SmallText(text: "${advert["link"]}")
                                      ],
                                     )
                                    ],
                                  ),
                                ),
                              );
                            }else{
                              return Container(
                                decoration: ThemeHelper().containerDecoration2(),
                                padding: ThemeHelper().widgetPadding(horizontal: 10.0, vertical:10.0),
                                margin:EdgeInsets.symmetric(vertical: 10.0),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Icon(Icons.verified),
                                        const SizedBox(width:5.0),
                                        Container(
                                          padding:EdgeInsets.all(4.0),
                                          decoration: BoxDecoration(
                                            color:Colors.blueAccent,
                                            borderRadius:BorderRadius.circular(4.0)
                                          ),
                                          child: LightText(text: "Ad"))
                                      ],
                                    ),
                                
                                    Row(
                                      children: [
                                        Expanded(child: MediumText(text: "${advert["description"]}"))
                                      ],
                                    ),
                                    const SizedBox(
                                      height:10.0
                                    ),
                                
                                    CachedNetworkImage(imageUrl: advert["banner"],
                                    imageBuilder: (context,banner){
                                      return Container(
                                        height:MediaQuery.of(context).size.height * 0.25,
                                        width:double.maxFinite,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10.0),
                                          image:DecorationImage(image: banner,fit:BoxFit.cover)
                                        ),
                                      );
                                    },
                                    ),
                                
                                   const SizedBox(height:10.0),
                                 
                                  ],
                                ),
                              );
                            }
                          }
                        }else{
                          return const SizedBox();
                        }
                      }
                    );
                    //ads
                   }else{
                    return Container(child: Column(
                      children: [
                        FeedCard(feed: feed),
                        feed.userId == user!.uid ? Column(
                          children: [
                            const SizedBox(),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                GestureDetector(
                                  child: Container(
                                    padding: EdgeInsets.all(4.0),
                                    decoration: BoxDecoration(
                                      shape:BoxShape.circle,
                                      color:Color(0xFFFFFFFF)
                                    ),
                                    child: Image(image:AssetImage(AppImages.deleteIcon),width:20.0)),
                                  onTap:(){
                                    setState(() {
                                      activeFeed = feed;
                                     activeFeedIndex = state.feeds.indexOf(feed);
                                    });
                                    confirmDelete();
                                  }
                                )
                              ],
                            )
                          ],
                        ) : const SizedBox()
                      ],
                    ));
                   }
                },
              );
              }else{
                return const SizedBox(
                  child: Center(child: Text("")),
                );
              }
            }
          )
        ),
      ),

      
    );
  }
}