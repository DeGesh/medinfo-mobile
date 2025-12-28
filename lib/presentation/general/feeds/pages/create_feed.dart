import 'dart:io';
import 'dart:typed_data';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/bigtext.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/feed.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/general/feeds/bloc/feed_bloc.dart';
import 'package:degesh/presentation/general/feeds/states.dart/feed_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class CreateFeed extends StatefulWidget {
  const CreateFeed({super.key});

  @override
  State<CreateFeed> createState() => _CreateFeedState();
}

class _CreateFeedState extends State<CreateFeed> {
 bool isLoading = false;
 final TextEditingController titleController = TextEditingController();
 final TextEditingController writeupController = TextEditingController();
  bool isImageAdded = false;
 final _picker = ImagePicker();
 XFile? _imageFile;
 Uint8List? _newimageFile;
 Uint8List? displayImage;
ImagePicker imagePicker = ImagePicker();
final GlobalKey<FormState> formkey = GlobalKey<FormState>();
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


 postFeed() async{
  if(!formkey.currentState!.validate()){
    return;
  }else{
    formkey.currentState!.save();
    final feedBloc = context.read<FeedBloc>();
    Feed feed = Feed(
      id: DateTime.now().millisecondsSinceEpoch.toString(), 
      comments: 0, 
      content: writeupController.text, 
      created: DateTime.now().millisecondsSinceEpoch, 
      date: Timestamp.fromDate(DateTime.now()),
      image: "", 
      status: "published", 
      title: titleController.text, 
      userId: user!.uid, 
      views: 0);
     if(_imageFile == null){
          feedBloc.createFeed(null,feed);
     }else{
        feedBloc.createFeed(File(_imageFile!.path), feed);
     }
     
  }



 }




 @override
 void initState() {
    super.initState();
    setState(() {
      user = context.read<AuthBloc>().appUser;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar(
        //iconTheme: const IconThemeData(color:Color(0xFFFFFFFF)),
    
        title:const MediumText(text: "create feed"),
        centerTitle: true,
      ),
      
       body:SafeArea(
        child: Container(
          padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
          child: SingleChildScrollView(
            child: Form(
              key:formkey,
              child: Column(
                children: [
                  ThemeHelper().gap(context, 0.02),
                 const BigText(text: "Create feed"),
                 const SmallText(text: "fill up the details below to create your own feeds"),
              
                 ThemeHelper().gap(context, 0.02),
              
                 
                  const SizedBox(height:20.0),
                    _imageFile != null ? Container(
                      height:MediaQuery.of(context).size.height * 0.4,width:double.maxFinite,
                      decoration:BoxDecoration(
                        borderRadius:BorderRadius.circular(10.0),
                        image:DecorationImage(image:MemoryImage(_newimageFile!),fit: BoxFit.cover)
                      )
              
                    ): const SizedBox(),
              
              
                      Row(
                        children: [
                          const MediumText(text: "Feed gallary image(optional)"),
                        ],
                      ),
                      const SizedBox(height:5.0),
                      TextFormField(
                        readOnly:  true,
                        onTap:(){
                                    _pickGallaryImage();
                        },
                        style:TextStyle(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0,fontFamily: Constants().font),
                        decoration:InputDecoration(
                                    hintText:"Add image",
                                    border:InputBorder.none,
                                    hintStyle: TextStyle(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0,fontFamily: Constants().font)
                        )
                      ),
              
              
              
               ThemeHelper().gap(context, 0.03),
              
              
                 Row(
                   children: [
                     const MediumText(text: "Feed title"),
                   ],
                 ),
                 const SizedBox(height:5.0),
                 TextFormField(controller: titleController,keyboardType: TextInputType.text,
                 textCapitalization: TextCapitalization.words,
                 style:inputStyle(),
                 validator: (value){
                  if(value!.isEmpty){
                    return "please enter a title for the feed";
                  }
                  return null;
                 },decoration: InputDecoration(
                  hintText: "Enter feed title"
                 ),
              
                 ),
              
                 ThemeHelper().gap(context, 0.03),
              
                  Row(
                    children: [
                      const MediumText(text: "Content"),
                    ],
                  ),
                  const SizedBox(height:5.0),
                   TextFormField(
                     keyboardType: TextInputType.text,
                     style:inputStyle(),
                     validator:(value){
                      if(value!.isEmpty){
              return "please enter your write up for the feed";
                      }
                      return null;
                     },
                     controller: writeupController,
                      maxLines: 20,
                      minLines: 2,
                     decoration:InputDecoration(
                       hintText:"feed content",
                     )
                   ),
              
                   ThemeHelper().gap(context,0.02),
              
                  SizedBox(
                    width:double.maxFinite,
                    child: BlocConsumer<FeedBloc,FeedStates>
                    (builder: (context,state){
                      if(state is CreatingFeed){
                        return BigButton(context, text: "Upload Feed", pressed: (){
                    }, isLoading: true);
                      }else{
                        return BigButton(context, text: "Upload Feed", pressed: (){
                      postFeed();
                    }, isLoading: isLoading);
                      }
                    }, 
                    listener:(context,state) async{
                      if(state is CreateFeedError){
                        ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                      }else if(state is CreateFeedSuccess){
                        final feedBloc = context.read<FeedBloc>();
                        await feedBloc.addFeed(state.feed);
                        ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("feed created successfully"));

                      }
                    }),
                  ),
              
                  ThemeHelper().gap(context, 0.03)
                ],
              ),
            ),
          ),
        ),
       )
      
      );
  }
}