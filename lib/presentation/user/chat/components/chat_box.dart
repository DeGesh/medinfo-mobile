import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/message.dart';
import 'package:degesh/data/models/staffUserChat.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/user/chat/blocs/user_audio_message_bloc.dart';
import 'package:degesh/presentation/user/chat/blocs/user_chat_bloc.dart';
import 'package:degesh/presentation/user/chat/blocs/user_message_bloc.dart';
import 'package:degesh/presentation/user/chat/pages/send_personnel_gallary_message.dart';
import 'package:degesh/presentation/user/chat/pages/send_personnel_photo_message.dart';
import 'package:degesh/presentation/user/chat/states/user_audio_message_states.dart';
import 'package:degesh/presentation/user/chat/states/user_message_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:record/record.dart';

class ChatBox extends StatefulWidget {
  final String chatId;
  final String staffId;
  const ChatBox({super.key,required this.chatId,required this.staffId});

  @override
  State<ChatBox> createState() => _ChatBoxState(chatId,staffId);
}

class _ChatBoxState extends State<ChatBox> {
  String? chatId;
  String? staffId;
  _ChatBoxState(this.chatId,this.staffId);
  AppUser? user;
   bool isTyping = false;
   bool uploadingAudio = false;
   bool isRecording = false;
   final TextEditingController messageController = TextEditingController();
   late Record audioRecord;
   late AudioPlayer audioPlayer;
   String? audioPath = "";



    sendTextMessage() async{
    if(messageController.text.isEmpty){
      return false;
    }else{
        final userMessageBloc = context.read<UserMessageBloc>();
      if(chatId == "no chat"){
          var newChatId = DateTime.now().millisecondsSinceEpoch.toString();
          StaffUserChat chat = StaffUserChat(
            id: newChatId, 
            date: DateTime.now().microsecondsSinceEpoch, 
            lastMessage: messageController.text, 
            staff: staffId!, 
            unreadMessages: 0, 
            staffUnreadMessages: 1,
            user: user!.uid);
      
          String messageId = DateTime.now().millisecondsSinceEpoch.toString();
          Message message = Message(
            id: messageId, 
            chatId: newChatId, 
            created:  DateTime.now().millisecondsSinceEpoch, 
            messageContent: messageController.text, 
            messageType: "text", 
            sender: "user");
     
       userMessageBloc.sendMessage(newChat: true,chat:chat, message: message);
         
      }else{
          Message message = Message(
            id: DateTime.now().millisecondsSinceEpoch.toString(), 
            chatId: chatId!, 
            created: DateTime.now().millisecondsSinceEpoch, 
            messageContent: messageController.text, 
            messageType: "text", 
            sender: "user");
        userMessageBloc.sendMessage(newChat: false, message: message);
      }
    }
   }



     Future<void>startRecording() async{
       try{
        if(await audioRecord.hasPermission()){
           await audioRecord.start();
           setState(() {
             isRecording = true;
           });
          await audioPlayer.play(AssetSource("airhorn.mp3"));
          audioPlayer.onPlayerComplete.listen((a) async {
            await audioRecord.start();
           setState(() {
             isRecording = true;
           });
          });
        }
       }catch(e){
        print(e.toString());
       }
   }





   Future<void>stopRecording() async{
    try{
      String? path = await audioRecord.stop();
      setState(() {
        isRecording = false;
        audioPath = path!;
        uploadingAudio = true;

      });
      final userAudioMessageBloc = context.read<UserAudioMessageBloc>();
       if(chatId == "no chat"){
        var newChatId = DateTime.now().millisecondsSinceEpoch.toString();
        StaffUserChat chat = StaffUserChat(
          id: newChatId, 
          date: DateTime.now().millisecondsSinceEpoch, 
          lastMessage: "", 
          staff: staffId!,
           unreadMessages: 0, 
           user: user!.uid, 
           staffUnreadMessages: 1);

      Message message = Message(
        id: DateTime.now().millisecondsSinceEpoch.toString(), 
        chatId: newChatId,
         created: DateTime.now().millisecondsSinceEpoch,
          messageContent: "",
           messageType:"audio", sender: "user");
          
          userAudioMessageBloc.sendAudioMessage(newChat: true,chat:chat, audio:File(audioPath!), message: message);
       }else{
        
        Message message = Message(
          id: DateTime.now().millisecondsSinceEpoch.toString(), 
          chatId: chatId!, 
          created: DateTime.now().millisecondsSinceEpoch, 
          messageContent: "", 
          messageType: "audio", 
          sender: "user");

           userAudioMessageBloc.sendAudioMessage(newChat: false,audio:File(audioPath!), message: message);
      
       }

       setState(() {
         uploadingAudio = false;
       });

    }catch(e){
      print(e.toString());
    }
   }







    @override
   void initState() {
    super.initState();
    setState(() {
      user = context.read<AuthBloc>().appUser;
    });
   audioPlayer = AudioPlayer();
    audioRecord = Record();
  }


  @override
  void dispose() {
    audioRecord.dispose();
    audioPlayer.dispose();
    super.dispose();
  }




  @override
  Widget build(BuildContext context) {
    return Container(
        height: MediaQuery.of(context).size.height * 0.1,
        child: Row(
         children: [
           isTyping == false ? const SizedBox() : IconButton(
            onPressed: (){
              setState(() {
                isTyping = false;
              });
            },icon:Icon(Icons.arrow_forward_ios,color:Constants().primaryBackground)
           ),

            isTyping == true ? const SizedBox() : IconButton(
            onPressed: (){
              if(chatId == "no chat"){
                var newChatId =  DateTime.now().millisecondsSinceEpoch.toString();
                setState(() {
                  chatId = newChatId;
                });
            
                Navigator.push(context,MaterialPageRoute(builder:(context) => SendPersonnelGallaryMessage(chatId:newChatId,staff: {"staff_id" : staffId},newChat: true,)));
              }else{
                 Navigator.push(context,MaterialPageRoute(builder:(context) => SendPersonnelGallaryMessage(chatId:chatId,staff: {"staff_id" : staffId},newChat: false)));
              }
            },icon:Icon(Icons.photo,color:Constants().primaryBackground)
           ),


            isTyping == true ? const SizedBox() : IconButton(
            onPressed: (){
               if(chatId == "no chat"){
                var newChatId =  DateTime.now().millisecondsSinceEpoch.toString();
                setState(() {
                  chatId = newChatId;
                });
                Navigator.push(context,MaterialPageRoute(builder:(context) => SendPersonnelPhotoMessage(chatId:newChatId,staff: {"staff_id" : staffId},newChat: true,)));
              }else{
                 Navigator.push(context,MaterialPageRoute(builder:(context) => SendPersonnelPhotoMessage(chatId:chatId,staff: {"staff_id" : staffId},newChat: true)));
              }
            },icon:Icon(Icons.photo_camera,color:Constants().primaryBackground)
           ),


            isTyping == true ? const SizedBox() : SizedBox(
              child:BlocConsumer<UserAudioMessageBloc,UserAudioMessageStates>(builder:(context,state){
                if(state is SendingAudioMessage){
                  return ThemeHelper().micLoader();
                }else{
                  return GestureDetector(
              onLongPressEnd: (details){
                stopRecording();
              },
                         onLongPress : (){
              startRecording();
                         },
                         child:Icon(Icons.mic,color:isRecording == false ? Constants().primaryBackground : Colors.red,size:30.0)
                         );
                }
              }, listener: (context,state) async{
                if(state is SendAudioMessageError){
                  ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                }else if(state is SendAudioMessageSuccess){
                  if(chatId == "no chat"){
                    final userChatBloc = context.read<UserChatBloc>();
                    await userChatBloc.updatedChatId(state.chatId);
                  }
                  setState(() {
                    isRecording = false;
                  });
                }
              })
            ),

            const SizedBox(width:10.0),
           Container(
            width:isTyping == true ? MediaQuery.of(context).size.width * 0.7 : MediaQuery.of(context).size.width * 0.5,
           child:TextFormField(
            controller: messageController,
            onTap: (){
              if(isTyping == false){
                setState(() {
                  isTyping = true;
                
                });
              }
            },
          style:TextStyle(color:Colors.black,fontWeight:FontWeight.w900,fontSize:13.0,fontFamily: Constants().font),
        decoration:InputDecoration(
          hintText:"Message..",
          border:InputBorder.none,
          hintStyle: TextStyle(color:Colors.black,fontWeight:FontWeight.w900,fontSize:13.0,fontFamily: Constants().font)
        )
           )
           ),

            isTyping == false ? const SizedBox() : BlocConsumer<UserMessageBloc,UserMessageStates>(
              builder: (context,state){
                if(state is SendingMessage){
                  return IconButton(
            onPressed: (){
            },icon:Icon(Icons.send,color:Constants().primaryBackground)
           );
                }else{
                  return IconButton(
            onPressed: (){
              sendTextMessage();
            },icon:Icon(Icons.send,color:Constants().primaryBackground)
           );
                }
              }, listener:(context,state) async{
                if(state is SendMessageError){
                  ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                }else if(state is SendMessageSuccess){
                  if(chatId == "no chat"){
                    final userChatBloc = context.read<UserChatBloc>();
                    await userChatBloc.updatedChatId(state.chatId);
                    setState(() {
                      chatId = state.chatId;
                    });
                  }

                  messageController.clear();
                }
              }),

         ],
        ),
      );
  }
}