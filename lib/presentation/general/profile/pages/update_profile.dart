
import 'dart:io';
import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:country_state_city_pro/country_state_city_pro.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/modal_top.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/general/profile/bloc/profile_bloc.dart';
import 'package:degesh/presentation/general/profile/bloc/profile_states.dart';
import 'package:degesh/presentation/general/profile/pages/user_profile.dart';
import 'package:degesh/presentation/user/dashboard/components/user_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';


class UpdateProfile extends StatefulWidget {
  final AppUser user;
  const UpdateProfile({super.key,required this.user});

  @override
  State<UpdateProfile> createState() => _UpdateProfileState(user);
}

class _UpdateProfileState extends State<UpdateProfile> {
 AppUser? user;
 _UpdateProfileState(this.user);
 final TextEditingController nameController = TextEditingController();
 final TextEditingController phoneController = TextEditingController();
 final TextEditingController addressController = TextEditingController();
 final TextEditingController userCountry = TextEditingController();
final TextEditingController userState = TextEditingController();
final TextEditingController userCity = TextEditingController();
   String? countryCode;
   bool isImageAdded = false;
 final _picker = ImagePicker();
 XFile? _imageFile;
 Uint8List? _newimageFile;
 Uint8List? displayImage;
ImagePicker imagePicker = ImagePicker();

 Future<void> _pickGallaryImage() async{
  Navigator.pop(context);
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
    Navigator.pop(context);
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
   },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                  Image(image:AssetImage(AppImages.gallaryIcon),width:30.0),
                MediumText(text: "select From gallary")
              ],
            ),
          ),

          const SizedBox(height:20.0),


            GestureDetector(
              onTap:() async{
                 Navigator.pop(context);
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
              },
            child:  Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                 Image(image:AssetImage(AppImages.cameraIcon),width:30.0),
                MediumText(text: "take a picture")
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




 updateProfile(){
  final profileBloc = context.read<ProfileBloc>();
  var userData = {
    "uid" : user!.uid,
    "name" : nameController.text,
    "country" : userCity.text,
    "state" : userState.text,
    "city" : userCity.text,
    "phone" : phoneController.text,
    "address" : addressController.text
  };
  if(_imageFile == null){
    profileBloc.updateProfile(user:  userData,oldImage: user!.image);
  }else{
    profileBloc.updateProfile(image : File(_imageFile!.path),user:  userData,oldImage: user!.image);
  }
 }



 @override
 void initState() {
    super.initState();
    nameController.text = user!.name;
    phoneController.text = user!.phone;
    addressController.text = user!.address;
  }





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar(
        title:  MediumText(text: "Update Personnal Profile"),
        centerTitle: true,
     
      ),
      body:Container(
        height: MediaQuery.of(context).size.height * 0.9,
        padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.05,vertical: 10.0),
        child: ListView(
          children: [
          
            ThemeHelper().gap(context, 0.01),


            Stack(
              children: [

               

                _imageFile != null ? Container(
                    width:double.maxFinite,
               height : MediaQuery.of(context).size.height * 0.2,
              margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.02),
                    decoration:BoxDecoration(
                      shape:BoxShape.circle,
                       border:Border.all(color:Constants().primaryBackground),
                      image:DecorationImage(image:MemoryImage(_newimageFile!),fit: BoxFit.cover)
                    ),
                   
                  ) : SizedBox(
                    child: user!.image == "no image" ? Container(
                          width:double.maxFinite,
               height : MediaQuery.of(context).size.height * 0.2,
              margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.02),
                    decoration:BoxDecoration(
                      shape:BoxShape.circle,
                       border:Border.all(color:Constants().primaryBackground),
                       
                    ),
                    child:CircleAvatar(
                      child:Icon(Icons.person)
                    )
                    ) : CachedNetworkImage(
                      imageUrl: user!.image,
                      imageBuilder: (context,userImage){
                        return Container(
                          width:double.maxFinite,
               height : MediaQuery.of(context).size.height * 0.2,
              margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.02),
                    decoration:BoxDecoration(
                      shape:BoxShape.circle,
                       border:Border.all(color:Constants().primaryBackground),
                      image:DecorationImage(image:userImage,fit: BoxFit.cover)
                    )
                    );
                      },
                    )
                  ),

                    Positioned(
                  right:MediaQuery.of(context).size.width * 0.25,
                  top:MediaQuery.of(context).size.height * 0.15,
                  child: IconButton(
                  onPressed: (){
                    showImageUploadModal();
                  },
                  icon:Icon(Icons.camera_alt,color:Constants().primaryBackground,size:35)
                 )),
              ],
            ),



            ThemeHelper().gap(context, 0.01),

             const Row(
              children: [
                MediumText(text: "Fullname")
              ],
            ),
            const SizedBox(height:5.0),
              
               TextFormField(
                style:inputStyle(),
                controller: nameController,
               ),

               ThemeHelper().gap(context, 0.02),
          
              const MediumText(text: "Country"),
              const SizedBox(height: 10.0),

             CountryStateCityPicker(
              
                country: userCountry,
                state: userState,
                city: userCity,
                dialogColor: Colors.grey.shade200,
                textFieldDecoration: InputDecoration(
                  labelStyle: GoogleFonts.nunitoSans(fontSize:12.0,fontWeight:FontWeight.w400),
                  hintStyle: GoogleFonts.nunitoSans(fontSize:12.0,fontWeight:FontWeight.w400),
                  fillColor: Colors.transparent,
                  filled: true,
                  suffixIcon: const Icon(Icons.arrow_downward_rounded,size:20.0),
                  border: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.grey),
            borderRadius: BorderRadius.circular(20.0),
        )
                  
                  )
            ),

            const SizedBox(height: 20.0),




             const Row(
              children: [
                MediumText(text: "Phone")
              ],
            ),
             const SizedBox(height: 5.0),
            TextFormField(
              style:inputStyle(),
              controller: phoneController,keyboardType: TextInputType.phone),

            ThemeHelper().gap(context, 0.02),


                  const Row(
              children: [
                MediumText(text: "Address")
              ],
            ),
            const SizedBox(height:5.0),
              TextFormField(
                style:inputStyle(),
                controller: addressController,keyboardType: TextInputType.streetAddress),

              ThemeHelper().gap(context,0.02),

               BlocConsumer<ProfileBloc,ProfileStates>(
                builder: (context,state){
                  if(state is UpdatingProfile){
                    return BigButton(context, text: "Update", pressed: () async{
              
              },isLoading: true);
                  }else{
                    return  BigButton(context, text: "Update", pressed: () async{
                  updateProfile();
              },isLoading: false);
                  }
                }, 
                listener: (context,state){
                  if(state is UpdatingProfileError){
                    ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                  }else if(state is ProfileUpdated){
                    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => UserProfile(user:state.user)), (route) => false);
                  }
                }),

              ThemeHelper().gap(context, 0.02)

          ],
        ),
      )
    );
  }
}