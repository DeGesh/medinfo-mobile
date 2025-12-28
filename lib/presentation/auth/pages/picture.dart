
import 'dart:io';
import 'dart:typed_data';

import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/bigtext.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/modal_top.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/auth/bloc/signup_bloc.dart';
import 'package:degesh/presentation/auth/bloc/signup_states.dart';
import 'package:degesh/presentation/auth/pages/login.dart';
import 'package:degesh/presentation/director/dashboard/pages/director_dashboard.dart';
import 'package:degesh/presentation/user/dashboard/pages/dashboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';


class ImageUpload extends StatefulWidget {
  final String uid;
  final String password;
  const ImageUpload({super.key,required this.uid,required this.password});

  @override
  State<ImageUpload> createState() => _ImageState(uid,password);
}

class _ImageState extends State<ImageUpload> {
  String? uid;
  String? password;
_ImageState(this.uid,this.password);
final TextEditingController addressController = TextEditingController();
final TextEditingController ageController = TextEditingController();
dynamic gender = "male";
List genders = ["male","female"];
var provider;
bool isImageAdded = false;
 final _picker = ImagePicker();
 XFile? _imageFile;
 Uint8List? _newimageFile;
 Uint8List? displayImage;
ImagePicker imagePicker = ImagePicker();
final GlobalKey<FormState> formkey = GlobalKey<FormState>();


 Future<void> _pickGallaryImage() async{
  _imageFile = await _picker.pickImage(source:  ImageSource.gallery);
  Uint8List? img;
 if(_imageFile != null){
  img = await _imageFile!.readAsBytes();
 }


  if(_imageFile != null){
    setState(() {
      isImageAdded = true;
      _newimageFile = img;
    });
  }else{
    setState(() {
      isImageAdded = false;
    });
  }
 }


  Future<void> _pickPhotoImage() async{
   _imageFile = await _picker.pickImage(source:  ImageSource.camera);
     Uint8List? img;
 if(_imageFile != null){
  img = await _imageFile!.readAsBytes();
 }
  if(_imageFile != null){
    setState(() {
      isImageAdded = true;
      _newimageFile = img;
    });
  }else{
    setState(() {
      isImageAdded = false;
    });
  }
 }



 showImageUploadModal() async{
  await showModalBottomSheet(context: context, builder: (BuildContext context){
    return StatefulBuilder(builder: (BuildContext context,setstate){
      return Container(
        height:MediaQuery.of(context).size.height * 0.3,
        decoration:const BoxDecoration(
          color:Color(0xFFFFFFFF),
        ),
        padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04,vertical:20.0),
        child: Column(
          children: [
            const ModalTop(),
            const SizedBox(height:20.0),

          GestureDetector(
            onTap:() async{
              Navigator.pop(context);
            _pickGallaryImage();
   },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                 Image(image:AssetImage(AppImages.gallaryIcon),width:30.0),
                MediumText(text: "Select From gallery")
              ],
            ),
          ),

          const SizedBox(height:20.0),


            GestureDetector(
              onTap:() async{
         Navigator.pop(context);
         _pickPhotoImage();
              },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image(image:AssetImage(AppImages.cameraIcon),width:30.0),
                MediumText(text: "Take a picture")
              ],
            ),
          )
          ],
        ),
      );
    });
  });
  setState(() {
    
  });
 }






  uploadUserImage(String userId) async{
    final signupBloc = context.read<SignupBloc>();
    if(!formkey.currentState!.validate()){
      return;
    }else{
      formkey.currentState!.save();
      if(_imageFile == null){
          ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("please add an image"));
      }else{
        
     var data = {
      "gender" : gender,
      "age" : int.parse(ageController.text),
      "address" : addressController.text,
      "password" : password!
     };

   signupBloc.updateImage(data, File(_imageFile!.path), uid!);


      }
    }
  
  
  

 }





@override
void initState() {
    super.initState();
  }





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Constants().primaryBackground,
      ),
      body:SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
            child: Form(
              key:formkey,
              child: Column(
                children: [
                  SizedBox(height:MediaQuery.of(context).size.height * 0.08),
                  const Row(
                    children: [
                      BigText(text:"Complete Profile Setup")
                    ],
                  ),
                  
                  const SizedBox(height:10.0),
                  const Row(
                    children: [
                      Expanded(child: SmallText(text: "please fill the details below to complete account profile"))
                    ],
                  ),
              
                  const SizedBox(height:30.0),
              
                    _imageFile != null ? Container(
                        width:double.maxFinite,
                   height : MediaQuery.of(context).size.height * 0.2,
                  margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.02),
                        decoration:BoxDecoration(
                          shape:BoxShape.circle,
                           border:Border.all(color:Constants().primaryBackground),
                          image:DecorationImage(image:MemoryImage(_newimageFile!),fit: BoxFit.cover)
                        ),
                       
                      ): const SizedBox(),
              
                  Row(
                    children: [
                      const MediumText(text: "Profile Image"),
                    ],
                  ),
                  const SizedBox(height:5.0),
                  TextFormField(
                    readOnly: true,
                    onTap: (){
                       showImageUploadModal();
                    },
                    style: inputStyle(),
                    decoration: InputDecoration(
                      hintText: "Select image"
                    ),
                  ),
              
                  ThemeHelper().gap(context,0.02),
               
              
                  Row(
                    children: [
                      MediumText(text: "Age"),
                    ],
                  ),
                  const SizedBox(height: 5.0),
                  TextFormField(
                    controller:ageController,
                    keyboardType: TextInputType.number,
                    style:inputStyle(),
                    decoration: InputDecoration(
                      hintText: "Enter your age"
                    ),
              
                    validator: (value){
                      if(value!.isEmpty){
              return "please enter age";
                      }
                      return null;
                    },
                  ),
              
                  ThemeHelper().gap(context,0.02),
              
                  Row(
                    children: [
                      MediumText(text: "Address"),
                    ],
                  ),
                  const SizedBox(height:5.0),
                  TextFormField(
                    controller: addressController,
                    keyboardType: TextInputType.streetAddress,
                    style:inputStyle(),
                    validator: (value){
                      if(value!.isEmpty){
              return "Enter your address";
                      }
                      return null;
                    },
                    decoration:InputDecoration(
                      hintText: 'Enter your address'
                    )
                  )
                 ,
              
                 ThemeHelper().gap(context, 0.02),
              
              
                   Row(
                     children: [
                       const MediumText(text: "Gender"),
                     ],
                   ),
                Container(
                  width:double.maxFinite,
                    margin:const EdgeInsets.only(bottom:35.0,top:10.0),
                    padding:const EdgeInsets.only(left:10.0,right:10.0),
                     decoration:BoxDecoration(
                      borderRadius:BorderRadius.circular(12.0),
                      border:Border.all(
              color:Colors.grey,width:1.0
                      ),
                      color:Colors.transparent
                     ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton(
              value:gender,
              items: genders.map((item){
                return DropdownMenuItem(child: Text("$item",style:TextStyle(fontFamily: Constants().font,color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0)),value:item);
              }).toList(), 
              onChanged: (value){
                setState(() {
                  gender = value;
                });
              }
              ),
                    )
                  ),
              
              
                  SizedBox(
                    width:double.maxFinite,
                    child: BlocConsumer<SignupBloc,SignupStates>(
                      builder: (context,state){
                        if(state is UpdatingImage){
                          return BigButton(context, text: "Update", pressed: (){
                    }, isLoading: true);
                        }else{
                        return   BigButton(context, text: "Update", pressed: (){
                      uploadUserImage(uid!);
                    }, isLoading:false);
                        }
                      }, 
                      listener: (context,state){
                        if(state is UpdatingImageError){
                          ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                        }else if(state is UpdatingImageSuccess){
                          final authBloc = context.read<AuthBloc>();
                          authBloc.updateAuth(state.user);
                          if(state.user.usertype == "Personal User"){
                             Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => UserDashboard(selectedIndex: 0)), (route) => false);
                          }else if(state.user.usertype == "Organization"){
                                        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => DirectorDashboard(selectedIndex: 0)), (route) => false);
                          }
                        }
                      }),
                  ),
              
                     ThemeHelper().gap(context, 0.02),
              
                     GestureDetector(
                      onTap: (){},
                      child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                BlocConsumer<SignupBloc,SignupStates>(
                  builder:(context,state){
                    if(state is SkippingImage){
                      return Text("Processing...",style:TextStyle(fontWeight: FontWeight.bold,fontFamily: Constants().font,color:Constants().primaryBackground));
                    }else{
                      return Text("Skip",style:TextStyle(fontWeight: FontWeight.bold,fontFamily: Constants().font,color:Constants().primaryBackground));
                    }
                  }, listener: (context,state){
                    if(state is SkippingImageError){
                      ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => Login()), (route) => false);
                    }else if(state is SkippingImageSuccess){
                        final authBloc = context.read<AuthBloc>();
                          authBloc.updateAuth(state.user);
                          if(state.user.usertype == "Personal User"){
                             Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => UserDashboard(selectedIndex: 0)), (route) => false);
                          }else if(state.user.usertype == "Organization"){
                        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => DirectorDashboard(selectedIndex: 0)), (route) => false);
                          }
                    }
                  }),
              ],
                      ),
                     ),
              
              
              const SizedBox(height: 30.0)
                ],
              ),
            ),
          ),
        ),
      )
    );
  }
}