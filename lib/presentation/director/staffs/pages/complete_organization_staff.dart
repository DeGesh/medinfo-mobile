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
import 'package:degesh/presentation/director/staffs/blocs/add_staff_bloc.dart';
import 'package:degesh/presentation/director/staffs/pages/organization_staffs.dart';
import 'package:degesh/presentation/director/staffs/states/add_staff_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class CompleteOrganizationStaff extends StatefulWidget {
  final String uid;
  const CompleteOrganizationStaff({super.key,required this.uid});

  @override
  State<CompleteOrganizationStaff> createState() => _CompleteOrganizationStaffState(uid);
}

class _CompleteOrganizationStaffState extends State<CompleteOrganizationStaff> {
   String? uid;
   _CompleteOrganizationStaffState(this.uid);
final TextEditingController addressController = TextEditingController();
final TextEditingController ageController = TextEditingController();
dynamic gender = "male";
List genders = ["male","female"];
bool isImageAdded = false;
 final _picker = ImagePicker();
 XFile? _imageFile;
 Uint8List? _newimageFile;
 Uint8List? displayImage;
ImagePicker imagePicker = ImagePicker();
final GlobalKey<FormState> formkey = GlobalKey<FormState>();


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
  _imageFile = await _picker.pickImage(source:  ImageSource.gallery);
  Uint8List? img ;
  if(_imageFile != null){
    img = await _imageFile!.readAsBytes();
  }

  if(_imageFile != null){
    setstate((){
      isImageAdded = true;
      _newimageFile = img;
    });
  }else{
    setstate(() {
      isImageAdded = false;
    });
  }
            },
            child:  Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image(image:AssetImage(AppImages.allergyIcon),width:25.0),
                MediumText(text: "select From gallary")
              ],
            ),
          ),

          const SizedBox(height:20.0),


            GestureDetector(
              onTap:() async{
                   _imageFile = await _picker.pickImage(source:  ImageSource.camera);
                   Uint8List? img;
                   if(_imageFile != null){
                    img = await _imageFile!.readAsBytes();
                   }
  if(_imageFile != null){
    setstate((){
      _newimageFile = img;
      isImageAdded = true;
    });
  }else{
    setstate(() {
      isImageAdded  = false;
    });
  }
              },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image(image:AssetImage(AppImages.cameraIcon),width:25.0),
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






  uploadUserImage() async{
   if(!formkey.currentState!.validate()){
    return;
   }else if(_imageFile == null){
    ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("please select staff image"));
   }else{
    formkey.currentState!.save();
    var data = {"age" : int.parse(ageController.text),
    "address" : addressController.text,
    "gender" : gender
    };

    final addStaffBloc = context.read<AddStaffBloc>();
    addStaffBloc.completeStaffDetails(File(_imageFile!.path), data, uid!);

   }

 }





@override
void initState() {
    super.initState();
  }
 





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        title: const MediumText(text:"Complete staff registration"),
        centerTitle:  true,
      ),

       body:SafeArea(
        child: Container(
          padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
          child: SingleChildScrollView(
            child: Form(
              key:formkey,
              child: Column(
                children: [
                  SizedBox(height:MediaQuery.of(context).size.height * 0.05),
                  const Row(
                    children: [
                      BigText(text:"Complete Profile Setup")
                    ],
                  ),
                  
                  const SizedBox(height:10.0),
                  const Row(
                    children: [
                      Expanded(child: SmallText(text: "please fill the details below to complete Staff account profile"))
                    ],
                  ),
              
                  const SizedBox(height:30.0),
                Center(
                                child: Stack(
                                  children: [
                                    _imageFile == null ? const CircleAvatar(
                                  radius: 70.0,
                                  child: Icon(Icons.person,color:Color(0xFFFFFFFF),size:100.0),
                                ) : Container(
                        decoration:BoxDecoration(
                          shape:BoxShape.circle,
                           border:Border.all(color:Constants().primaryBackground),     
                        ),
                        child: CircleAvatar(
                           radius: 70.0,
                          backgroundImage: MemoryImage(_newimageFile!),
                        ),
                       
                      ),
              
                      Positioned(
                        bottom:4.0,right:4.0,
                        child: GestureDetector(
                          onTap: (){
                           showImageUploadModal();
                          },
                          child: Container(
                            width:36.0,height:36.0,
                            decoration:BoxDecoration(
                              shape:BoxShape.circle,
                              color:Colors.green,
                              border:Border.all(color:Constants().primaryBackground,width:2.0)
                            ),
                            child: const Icon(Icons.add),
                          ),
                        ),
                      )
                                  ],
                                ),
                              ),
              
               
               ThemeHelper().gap(context,0.03),
              
                  Row(
                    children: [
                      MediumText(text: "Age"),
                    ],
                  ),
                  const SizedBox(height:5.0),
                  TextFormField(controller: ageController,keyboardType: TextInputType.number,
                  style:inputStyle(),
                  decoration:InputDecoration(
                    hintText: "Enter staff age",
                  ),
                  validator:(value){
                    if(value!.isEmpty){
                      return "Please enter staff age";
                    }
                    return null;
                  }
                  ),

                  ThemeHelper().gap(context,0.03),
              
                  Row(
                    children: [
                      MediumText(text: "Address"),
                    ],
                  ),
                  const SizedBox(height:5.0),
                  TextFormField(controller: addressController,keyboardType: TextInputType.streetAddress,
                  style:inputStyle(),
                  decoration:InputDecoration(
                    hintText: "Residential address"
                  ),
                  validator: (value){
                    if(value!.isEmpty){
                      return "Enter staff Address";
                    }
                    return null;
                  },
                  ),


                  ThemeHelper().gap(context, 0.03),
              
              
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
                      borderRadius:BorderRadius.circular(20.0),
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
                    child: BlocConsumer<AddStaffBloc,AddStaffStates>(
                      builder:(context,state){
                        if(state is CompletingStaffDetails){
                          return BigButton(context, text: "Update", pressed: (){
                    }, isLoading: true);
                        }else{
                         return  BigButton(context, text: "Update", pressed: (){
                      uploadUserImage();
                    }, isLoading: false);
                        }
                      },
                      listener:(context,state){
                        if(state is CompleteStaffDetailsError){
                          ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                        }else if(state is CompleteStaffDetailsSuccess){
                          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => OrganizationStaffs()), (route) => false);
                        }
                      }
                    )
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