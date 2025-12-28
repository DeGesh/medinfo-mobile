import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/feed_card.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/general/feeds/bloc/user_feeds_bloc.dart';
import 'package:degesh/presentation/general/feeds/components/feed_loader.dart';
import 'package:degesh/presentation/general/feeds/states.dart/user_feeds_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';

class AuthorProfile extends StatefulWidget {
  final AppUser author;
   final String feedId;
  const AuthorProfile({super.key,required this.author,required this.feedId});

  @override
  State<AuthorProfile> createState() => _AuthorProfileState(author,feedId);
}

class _AuthorProfileState extends State<AuthorProfile> {
  AppUser? author;
   String? feedId;
  _AuthorProfileState(this.author,this.feedId);


  @override
  void initState() {
    super.initState();
    final userFeedsBloc = context.read<UserFeedsBloc>();
    userFeedsBloc.getUserFeeds(author!.uid,feedId);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: MediumText(text: "${author!.title} ${author!.name}"),
      ),

      body:SafeArea(
        child: ListView(
          children: [
            Stack(
              children: [
               
           author!.image == "no image" ? Container(
             height: MediaQuery.of(context).size.height * 0.4,
             child: Icon(Icons.person,size:100),
           ) :  CachedNetworkImage(
                  imageUrl: author!.image,
                  imageBuilder: (context,logo){
                    return Container(
                    height: MediaQuery.of(context).size.height * 0.4,
                    decoration: BoxDecoration(
                      image:DecorationImage(image : logo,fit:BoxFit.cover)
                    ),
                  );
                  },
                ),

                 Container(

                  margin: EdgeInsets.only(top:MediaQuery.of(context).size.height * 0.3,left: MediaQuery.of(context).size.width * 0.05,right: MediaQuery.of(context).size.width * 0.05),
                  decoration: ThemeHelper().containerDecoration2(),
                  padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MediumText(text: "${author!.title} ${author!.name}")
                        ],
                      ),

                 

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MediumText(text: "${author!.city}")
                        ],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MediumText(text: "${author!.country}")
                        ],
                      ),

                      const SizedBox(height:20.0),


                      ListTile(
                        leading: Container(
                          width:MediaQuery.of(context).size.width *0.2,
                           child:author!.image == "no image" ? CircleAvatar(
                            radius:30.0,
                            child: Icon(Icons.person),
                           ) : CachedNetworkImage(imageUrl: author!.image,
                           imageBuilder: (context,directorImage){
                            return CircleAvatar(
                              radius:30.0,
                              backgroundImage: directorImage,
                            );
                           },
                           ),
                        ),
                        title: MediumText(text: "${author!.title} ${author!.name.toUpperCase()}"),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const MediumText(text: "Author"),
                            MediumText(text: author!.phone),
                            SmallText(text: author!.email),
                             Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap:() async{
                              await FlutterPhoneDirectCaller.callNumber(author!.phone);
                            },
                            child: Container(
                              padding: ThemeHelper().widgetPadding(horizontal: 5.0, vertical: 5.0),
                              decoration:BoxDecoration(
                                borderRadius:BorderRadius.circular(10.0),
                                color:Colors.purple,
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.call,color:Color(0xFFFFFFFF)),
                                  //SizedBox(width:10.0),
                                  //LightText(text: 'Call')
                                ],
                              ),
                            ),
                          ),
                      
                          const SizedBox(width:30.0),
                      
                        
                           
                        ],
                      )
                            
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

        ThemeHelper().gap(context,0.005),
            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 15.0),
              child: const MediumText(text: "Other Feeds"),
            ),

              
              BlocBuilder<UserFeedsBloc,UserFeedsStates>(builder: (context,state){
                if(state is GettingUserFeeds){
                  return Column(
                    children: [
                      FeedLoader(),
                      FeedLoader()
                    ],
                  );
                }else if(state is GetUserFeedsError){
                  return ErrorPage(message: state.message);
                }else if(state is GetUserFeedsSuccess){
                 if(state.feeds.isEmpty){
                  return Center(
                    child: Column(
                      children: [
                        ThemeHelper().gap(context,0.04),
                        MediumText(text: "no other feeds record"),
                      ],
                    ),
                  );
                 }else{
                   return Column(
                    children: state.feeds.map((feed){
                      return FeedCard(feed: feed);
                    }).toList(),
                  );
                 }
                }else{
                  return const SizedBox();
                }
              })
          

          ],
        ),
      )
    );
  }
}