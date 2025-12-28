

import 'package:audioplayers/audioplayers.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/chat_image.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/user_circular_image.dart';
import 'package:degesh/common/widgets/user_mediumname.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/director/chats/userchat/blocs/staff_chat_bloc.dart';
import 'package:degesh/presentation/director/chats/userchat/components/staff_chat_box.dart';
import 'package:degesh/presentation/director/chats/userchat/states/staff_chat_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:record/record.dart';

class StaffPersonalChat extends StatefulWidget {
  final Map chatUser;
  const StaffPersonalChat({super.key,required this.chatUser});

  @override
  State<StaffPersonalChat> createState() => _StaffPersonalChatState(chatUser);
}

class _StaffPersonalChatState extends State<StaffPersonalChat> {
   Map? chatUser;
   _StaffPersonalChatState(this.chatUser);
   String? chatId;
   AppUser? user;



   bool isTyping = false;
   bool uploadingAudio = false;
   bool isRecording = false;
   final TextEditingController messageController = TextEditingController();
   late Record audioRecord;
   late AudioPlayer audioPlayer;
   String? audioPath = "";
   CollectionReference chats = FirebaseFirestore.instance.collection("staff_user_chat_messages");
  


  

   getChatId() async{
    final staffChatBloc = context.read<StaffChatBloc>();
    staffChatBloc.getChatId(chatUser!["user_id"],user!.uid,"staff");

   }


 

   





   @override
   void initState() {
    super.initState();
    setState(() {
      user = context.read<AuthBloc>().appUser;
    });
   audioPlayer = AudioPlayer();
    audioRecord = Record();
    getChatId();
  }


  @override
  void dispose() {
    audioRecord.dispose();
    audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            UserCircularImage(id: chatUser!["user_id"]),

            const SizedBox(width:20.0),
            UserMediumName(id:chatUser!["user_id"])
          ],
        ),
      ),

      body:BlocBuilder<StaffChatBloc,StaffChatStates>(builder: (context,state){
        if(state is GettingChatId){
          return const SizedBox();
        }else if(state is GetChatIdError){
          return ErrorPage(message: state.message);
        }else if(state is GetChatIdSuccess){
          if(state.chatId == "no chat"){
            return SafeArea(
              child: Container()
            );
          }else{
          return Container(
        margin:EdgeInsets.only(bottom:MediaQuery.of(context).size.height * 0.12),
        child: StreamBuilder(
          stream:  chats.where("chat_id",isEqualTo: state.chatId).orderBy("created",descending: false).snapshots(), 
          builder: (context,AsyncSnapshot<QuerySnapshot> chatStreams){
            if(chatStreams.hasData){
              return ListView.builder(
                itemCount:chatStreams.data!.docs.length,
                itemBuilder: (context,index){
                 final DocumentSnapshot message = chatStreams.data!.docs[index];
                 if(message["sender"] == "staff"){
                  if(message["message_type"] == "text"){
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width:MediaQuery.of(context).size.width * 0.7,
                          padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
                          margin:EdgeInsets.only(right:MediaQuery.of(context).size.width * 0.04,top:15.0,bottom:15.0),
                          decoration:BoxDecoration(
                            borderRadius:BorderRadius.circular(14),
                            color:Constants().primaryBackground
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Text("${ThemeHelper().convertDate(message["created"])}",style:GoogleFonts.nunitoSans(color: Color(0xFFFFFFFF),fontSize: 10.0,fontWeight: FontWeight.w400))
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(child: Text(message["message_content"],style: GoogleFonts.nunitoSans(color: Color(0xFFFFFFFF),fontSize: 12.0,fontWeight: FontWeight.w400),),)
                                ],
                              ),
                            ],
                          ),
                        )
                      ],
                    );
                  }else if(message["message_type"] == "image"){
                    return GestureDetector(
                      onTap:(){
                        Navigator.push(context,MaterialPageRoute(builder:(context) => ChatImage(imageurl: message["message_content"])));
                      },
                      child: CachedNetworkImage(
                        imageUrl: message["message_content"],
                        imageBuilder:(context,messageImage){
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                margin:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04,vertical: 10.0),
                                child: Column(
                                  children: [
                                    Container(
                                      height:MediaQuery.of(context).size.height * 0.26,
                                      width:MediaQuery.of(context).size.width * 0.5,
                                      decoration:BoxDecoration(
                                        border:Border.all(color:Constants().primaryBackground,width:4),
                                        borderRadius:BorderRadius.only(topRight: Radius.circular(14.0),topLeft: Radius.circular(14.0)),
                                        image:DecorationImage(image:messageImage,fit:BoxFit.cover)
                                      )
                                    ),
                                
                                    Container(
                                        width:MediaQuery.of(context).size.width * 0.5,
                                      decoration: BoxDecoration(
                                        color:Constants().primaryBackground,
                                         borderRadius:BorderRadius.only(bottomRight: Radius.circular(14.0),bottomLeft: Radius.circular(14.0)),
                                      ),
                                      padding:EdgeInsets.symmetric(vertical: 10.0,horizontal: 5.0),
                                      child: SizedBox(width:MediaQuery.of(context).size.width * 0.4,
                                      child: Text("${ThemeHelper().convertDate(message["created"])}",style:GoogleFonts.nunitoSans(color: Color(0xFFFFFFFF),fontSize: 10.0,fontWeight: FontWeight.w400)),
                                      ),
                                    )
                                  ],
                                ),
                              )
                            ],
                          );
                        }
                        ),
                    );
                  }else{
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          margin:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04,vertical: 5.0),
                           width:MediaQuery.of(context).size.width * 0.5,
                           //height:30.0,
                           padding:ThemeHelper().widgetPadding(horizontal: 5, vertical: 5),
                          decoration:BoxDecoration(
                            borderRadius:BorderRadius.circular(14.0),
                            color:Constants().primaryBackground
                          ),

                          child: Column(
                            children: [
                              Row(
                                children: [
                                  IconButton(onPressed: () async{
                                    await audioPlayer.play(UrlSource(message["message_content"]));
                                  }, icon: const Icon(Icons.play_arrow,color:Color(0xFFFFFFFF))),
                                  SizedBox(
                                    width:120.0,
                                    child: Slider(value: 0, onChanged: (value){}))
                                ],
                              ),

                              SizedBox(
                                width:MediaQuery.of(context).size.width * 0.4,
                                child: Text("${ThemeHelper().convertDate(message["created"])}",style:GoogleFonts.nunitoSans(color: Color(0xFFFFFFFF),fontSize: 10.0,fontWeight: FontWeight.w400)),
                              )
                            ],
                          ),
                        ),
                      ],
                    );
                  }
        
                 }else{
                     //staff message part
                     if(message["message_type"] == "text"){
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width:MediaQuery.of(context).size.width * 0.7,
                          padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
                          margin:EdgeInsets.only(right:MediaQuery.of(context).size.width * 0.04,top:15.0,bottom:15.0),
                          decoration:BoxDecoration(
                            borderRadius:BorderRadius.circular(14),
                            color:Constants().primaryBackground.withOpacity(0.8)
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Text("${ThemeHelper().convertDate(message["created"])}",style:GoogleFonts.nunitoSans(color: Color(0xFFFFFFFF),fontSize: 10.0,fontWeight: FontWeight.w400))
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(child: Text(message["message_content"],style: GoogleFonts.nunitoSans(color: Color(0xFFFFFFFF),fontSize: 12.0,fontWeight: FontWeight.w400),),)
                                ],
                              ),
                            ],
                          ),
                        )
                      ],
                    );
                  }else if(message["message_type"] == "image"){
                    return GestureDetector(
                      onTap:(){
                        Navigator.push(context,MaterialPageRoute(builder:(context) => ChatImage(imageurl: message["message_content"])));
                      },
                      child: CachedNetworkImage(
                        imageUrl: message["message_content"],
                        imageBuilder:(context,messageImage){
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                margin:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04,vertical: 10.0),
                                child: Column(
                                  children: [
                                    Container(
                                      height:MediaQuery.of(context).size.height * 0.26,
                                      width:MediaQuery.of(context).size.width * 0.5,
                                      decoration:BoxDecoration(
                                        border:Border.all(color:Constants().primaryBackground.withOpacity(0.8),width:4),
                                        borderRadius:BorderRadius.only(topRight: Radius.circular(14.0),topLeft: Radius.circular(14.0)),
                                        image:DecorationImage(image:messageImage,fit:BoxFit.cover)
                                      )
                                    ),
                                
                                    Container(
                                        width:MediaQuery.of(context).size.width * 0.5,
                                      decoration: BoxDecoration(
                                        color:Constants().primaryBackground.withOpacity(0.8),
                                         borderRadius:BorderRadius.only(bottomRight: Radius.circular(14.0),bottomLeft: Radius.circular(14.0)),
                                      ),
                                      padding:EdgeInsets.symmetric(vertical: 10.0,horizontal: 5.0),
                                      child: SizedBox(width:MediaQuery.of(context).size.width * 0.4,
                                      child: Text("${ThemeHelper().convertDate(message["created"])}",style:GoogleFonts.nunitoSans(color: Color(0xFFFFFFFF),fontSize: 10.0,fontWeight: FontWeight.w400)),
                                      ),
                                    )
                                  ],
                                ),
                              )
                            ],
                          );
                        }
                        ),
                    );
                  }else{
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          margin:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04,vertical: 10.0),
                           width:MediaQuery.of(context).size.width * 0.5,
                           //height:30.0,
                           padding:ThemeHelper().widgetPadding(horizontal: 5, vertical: 10),
                          decoration:BoxDecoration(
                            borderRadius:BorderRadius.circular(14.0),
                            color:Constants().primaryBackground.withOpacity(0.5)
                          ),

                          child: Column(
                            children: [
                              Row(
                                children: [
                                  IconButton(onPressed: () async{
                                    await audioPlayer.play(UrlSource(message["message_content"]));
                                  }, icon: const Icon(Icons.play_arrow,color:Color(0xFFFFFFFF))),
                                  SizedBox(
                                    width:120.0,
                                    child: Slider(value: 0, onChanged: (value){}))
                                ],
                              ),

                                SizedBox(
                                width:MediaQuery.of(context).size.width * 0.4,
                                child: Text("${ThemeHelper().convertDate(message["created"])}",style:GoogleFonts.nunitoSans(color: Color(0xFFFFFFFF),fontSize: 10.0,fontWeight: FontWeight.w400)),
                              )
                            ],
                          ),
                        ),
                      ],
                    );
                  }


                     //end of staff message part
                 }
                }
                );
            }else{
              return const SizedBox();
            }
          },
        ),
      );
          }
        }else{
          return const SizedBox();
        }
      }),
      
      




      bottomSheet:BlocBuilder<StaffChatBloc,StaffChatStates>(builder: (context,state){
        if(state is GetChatIdSuccess){
          return StaffChatBox(chatId: state.chatId,userId:chatUser!["user_id"]);
        }else{
          return const SizedBox();
        }
      }) ,
    );
  }
}