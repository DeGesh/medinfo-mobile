import 'dart:io';
import 'dart:typed_data';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/message.dart';
import 'package:degesh/data/models/organization_chat.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/director/chats/staffchat/blocs/director_staff_chat_bloc.dart';
import 'package:degesh/presentation/director/chats/staffchat/blocs/director_staff_chat_image_message_bloc.dart';
import 'package:degesh/presentation/director/chats/staffchat/states/director_staff_chat_image_message_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';


class DirectorStaffChatGallaryMessage extends StatefulWidget {
  final String? chatId;
  final Map? staff;
  final bool newChat;
  const DirectorStaffChatGallaryMessage({super.key,required this.chatId,required this.staff,required this.newChat});

  @override
  State<DirectorStaffChatGallaryMessage> createState() => _DirectorStaffChatGallaryMessageState(chatId,staff,newChat);
}

class _DirectorStaffChatGallaryMessageState extends State<DirectorStaffChatGallaryMessage> {
  String? chatId;
  Map? staff;
  bool? newChat;
  _DirectorStaffChatGallaryMessageState(this.chatId,this.staff,this.newChat);
  var provider;
    XFile? _imageFile;
 Uint8List? _newimageFile;
 final _picker = ImagePicker();
 bool isImageAdded = false;
 AppUser? user;
 



 Future<void> _pickGallaryImage() async{
   _imageFile = await _picker.pickImage(source:  ImageSource.gallery);
Uint8List? img;
  if(_imageFile != null){
    img = await _imageFile!.readAsBytes();
  }

  if(_imageFile != null){
    setState(() {
      _newimageFile = img;
      isImageAdded = true;
    });
  }else{
    setState(() {
      isImageAdded = false;
    });
  }
 }


 uploadImageChat() async{
  if(_imageFile == null){
    return false;
  }else{
    final directorImageMessageBloc = context.read<DirectorStaffChatImageMessageBloc>();
    if(newChat == true){
      OrganizationChat chat = OrganizationChat(
      id: chatId!, 
      date: DateTime.now().millisecondsSinceEpoch, 
      lastMessage: "", 
      staffId: staff!["staff_id"], 
      directorUnreadMessages: 0, 
      directorId: user!.uid, 
      staffUnreadMessages:1);

      Message message = Message(
        id: DateTime.now().millisecondsSinceEpoch.toString(), 
        chatId: chatId!, 
        created: DateTime.now().millisecondsSinceEpoch, 
        messageContent: "", 
        messageType: "image", 
        sender:"director");

        directorImageMessageBloc.sendMessage(newChat: true,chat:chat, message: message, image: File(_imageFile!.path));
    }else{
        Message message = Message(
        id: DateTime.now().millisecondsSinceEpoch.toString(), 
        chatId: chatId!, 
        created: DateTime.now().millisecondsSinceEpoch, 
        messageContent: "", 
        messageType: "image", 
        sender:"director");

       directorImageMessageBloc.sendMessage(newChat:false, message: message, image:File(_imageFile!.path));
    }
   

 
  }
 }


  @override
  void initState() {
    super.initState();
    setState(() {
        user = context.read<AuthBloc>().appUser;
    });
    _pickGallaryImage();
  }
  
  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          GestureDetector(
              onTap: (){
                _pickGallaryImage();
              },
              child:  Container(
                margin: EdgeInsets.only(right:MediaQuery.of(context).size.width * 0.1),
                child: const MediumText(text: "Select Image"))
            ) 
        ],
      
        automaticallyImplyLeading: false,
        leading: IconButton(onPressed:(){
          Navigator.pop(context);
        },icon:const Icon(Icons.cancel,size:40.0)),
      ),

      body:SafeArea(
        child: _imageFile == null ? Container() : Container(
          margin:EdgeInsets.only(top:MediaQuery.of(context).size.height * 0.1),
          height:MediaQuery.of(context).size.height * 0.7,
          width:double.maxFinite,
          decoration:BoxDecoration(
          image:DecorationImage(image:MemoryImage(_newimageFile!),fit: BoxFit.cover)

          )
        ),
      ),

      bottomSheet: Container(
        padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04,vertical: 10.0),
        height: MediaQuery.of(context).size.height * 0.1,
        decoration:BoxDecoration(
          borderRadius:BorderRadius.zero,
         // color:Constants().primaryBackground
        ),
        child: BlocConsumer<DirectorStaffChatImageMessageBloc,DirectorStaffChatImageMessageStates>(builder: (context,state){
          if(state is SendingImageMessage){
            return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
              Text("sending...",style:TextStyle(color:Constants().primaryBackground,fontWeight:FontWeight.bold)) ,
            IconButton(onPressed: (){
            }, icon:Icon(Icons.send,color:Constants().primaryBackground,size:30.0))
          ],
        );
          }else{
            return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
              const MediumText(text: "send message"),
            IconButton(onPressed: (){
             uploadImageChat();
            }, icon:Icon(Icons.send,color:Constants().primaryBackground,size:30.0))
          ],
        );
          }
        }, listener: (context,state) async{
          if(state is SendImageMessageError){
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
          }else if(state is SendImageMessageSuccess){
            if(newChat == true){
              final directorStaffChatBloc = context.read<DirectorStaffChatBloc>();
              await directorStaffChatBloc.updatedChatId(state.chatId);
              setState(() {
                newChat = false;
              });
            }

            Navigator.pop(context);
          }
        }),
      ),
    );
  }
}