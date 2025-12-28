import 'dart:io';
import 'dart:typed_data';
import 'package:country_state_city_pro/country_state_city_pro.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/bigtext.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/director/settings/blocs/organization_bloc.dart';
import 'package:degesh/presentation/director/settings/pages/organization_profile.dart';
import 'package:degesh/presentation/director/settings/states/organization_states.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class CreateOrganization extends StatefulWidget {
  const CreateOrganization({super.key});

  @override
  State<CreateOrganization> createState() => _CreateOrganizationState();
}

class _CreateOrganizationState extends State<CreateOrganization> {
 bool isLoading = false;
 final TextEditingController nameController = TextEditingController();
 final TextEditingController addressController = TextEditingController();
 final TextEditingController staffSizeController = TextEditingController();
 final TextEditingController positionController = TextEditingController();
 final TextEditingController descriptionController = TextEditingController();
 CollectionReference organizations = FirebaseFirestore.instance.collection("organizations");
 bool isImageAdded = false;
 final _picker = ImagePicker();
 XFile? _imageFile;
 Uint8List? _newimageFile;
 Uint8List? displayImage;
 XFile? _licenseFile;
 Uint8List? _newlicenseFile;
 Uint8List? licenseImage;
 final GlobalKey<FormState> formkey = GlobalKey<FormState>();

ImagePicker imagePicker = ImagePicker();
 final TextEditingController userCountry = TextEditingController();
  final TextEditingController userState = TextEditingController();
  final TextEditingController userCity = TextEditingController();
  var provider;
 String? fileName = "Select license document";
 dynamic fileSize;
 String? fileError;
 final TextEditingController documentNameController = TextEditingController();
 File? _file;
  dynamic licenseType = "Select license type";
  List licenseTypeList = [
    "Select license type","Document","Image"
  ];

  dynamic specialization;
  List specializations = [];
  bool loadPage = false;

  getSpecializations() async{
   var specializationData = await FirebaseFirestore.instance.collection("specializations").get();
   setState(() {
     for(var data in specializationData.docs){
      specializations.add(data["specialization"]);
     }
     specializations.add("others");
     specialization = specializationData.docs[0]["specialization"];
     loadPage = true;
   });
  }


  Future<void> _pickGallaryImage() async{
  _imageFile = await _picker.pickImage(source:  ImageSource.gallery);
  Uint8List? img;
  if(_imageFile != null){
    img =  await _imageFile!.readAsBytes();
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



 Future<void> _pickLicenseImage() async{
  try{
  _licenseFile = await _picker.pickImage(source:  ImageSource.gallery);
  Uint8List? img;
  if(_licenseFile != null){
    img =  await _licenseFile!.readAsBytes();
  }

  if(_licenseFile != null){
    setState(() {
      isImageAdded = true;
      _newlicenseFile = img;
    });
  }else{
    setState(() {
      isImageAdded = false;
    });
  }
  }catch(e){
    print(e.toString());
  }
 }


  Future<void> pickfile() async{
 final result = await FilePicker.platform.pickFiles(
  type:FileType.custom,
  allowedExtensions: ['pdf']
 );
 if(result != null){
  File file = File(result.files.first.path!);
  String? name = result.files.first.name;
   setState(() {
   _file = file;
   fileName = name;
   });
   print(_file);
 }
 }


 createOrganization() async{
   if(!formkey.currentState!.validate()){
    return;
   }else{
    formkey.currentState!.save();
      if(_imageFile == null){
      ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("select a display logo or image"));
    }  else if(userCountry.text == ""){
       ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("Enter country location"));
    }else if(userState.text == ""){
       ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("Enter state location"));
    }else if(userCity.text == ""){
       ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("Enter city location"));
    }else if(licenseType == "Select license type"){
      ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("please uploade a license"));
    }else if(licenseType == "image" && _licenseFile == null){
      ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("upload license image"));
    }else if(licenseType == "Document" && _file == null){
      ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("Upload license document"));
    } else{
     final organizationBloc = context.read<OrganizationBloc>();
     Organization organization = Organization(
      address: addressController.text, 
    agencyId: "", 
    city: userCity.text, 
    country: userCountry.text, 
    description: descriptionController.text, 
    directorId: context.read<AuthBloc>().appUser.uid, 
    id: DateTime.now().millisecondsSinceEpoch.toString(), 
    isPackageActive: false, 
    license: "",
    licenseType: licenseType, 
    logo: "", 
    name: nameController.text, 
    packageId: "", 
    specialization: specialization, 
    staffSize: int.parse(staffSizeController.text), 
    state: userState.text, 
    status: "registered");
   if(licenseType == "Image"){
   organizationBloc.createOrganization(license: File(_licenseFile!.path), logo: File(_imageFile!.path), organization: organization,position: positionController.text);
          }else if(licenseType == "Document"){
    organizationBloc.createOrganization(license: _file!, logo: File(_imageFile!.path), organization: organization, position: positionController.text,fileName: fileName!);
          }
 
     
        }
   }

    }
  
 



  @override
  initState(){
    super.initState();
    getSpecializations();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: const MediumText(text: "Create Organization"),
        centerTitle: true,
      ),
      body:loadPage == false ? ThemeHelper().pageLoader() :SafeArea(
        child: Container(
          padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
          child: SingleChildScrollView(
            child: Form(
              key:formkey,
              child: Column(
                children: [
                  SizedBox(height:MediaQuery.of(context).size .height * 0.05),
                  const BigText(text: "Organization Setup"),
                  const Row(
                    children: [
                      Expanded(child: SmallText(text: "Fill up the details below to set your organization  profile")),
                    ],
                  ),
              
                const SizedBox(height:20.0),
              
                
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
                     const MediumText(text: "Display Logo / image"),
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
                      hintText:"Add Logo or image",
                      border:InputBorder.none,
                      hintStyle: TextStyle(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0,fontFamily: Constants().font)
                    )
                  ),


                  ThemeHelper().gap(context,0.03),




              
               Row(
                 children: [
                   const MediumText(text: "Name"),
                 ],
               ),
               const SizedBox(height:5.0),
                TextFormField(
                  decoration: InputDecoration(
                    hintText:"Enter Organization name"
                  ),
                controller: nameController,
                keyboardType: TextInputType.text,
                style:inputStyle(),
                validator: (value){
                  if(value!.isEmpty){
                    return "please enter your organization name";
                  }
                  return null;
                },
                ),
              
                ThemeHelper().gap(context, 0.03),
               
              
                Row(
                  children: [
                    const MediumText(text: "Position"),
                  ],
                ),
                const SizedBox(height:5.0),
                TextFormField(
                  controller: positionController,
                  keyboardType: TextInputType.text,
                  style:inputStyle(),
                   validator:(value){
                    if(value!.isEmpty){
                      return "please enter your position in the organization";
                    }
                    return null;
                   },
                   decoration: InputDecoration(hintText:"Enter your position in the  Organization"),
                  ),

                  ThemeHelper().gap(context, 0.03),
               
                
                
                    Row(
                      children: [
                        const MediumText(text: "Your Specialization"),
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
              value:specialization,
              items: specializations.map((item){
                return DropdownMenuItem(value:item, child: Text("$item",style:GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0)));
              }).toList(), 
              onChanged: (value){
                setState(() {
                  specialization = value;
                });
              }
              ),
                    )
                  ),


              
              
              
              
              
                  Row(
                    children: [
                      const MediumText(text: "Service Description"),
                    ],
                  ),
                  const SizedBox(height:10.0),
                   TextFormField(
                     keyboardType: TextInputType.text,
                     controller: descriptionController,
                      maxLines: 10,
                      minLines: 3,
                     style:inputStyle(),
                     validator: (value){
                      if(value!.isEmpty){
                        return "please briefly describe your service";
                      }
                      return null;
                     },
                     decoration:InputDecoration(
                                 hintText:"Brief description of services rendered",
                                 border:InputBorder.none,
                  
                     )
                   ),
              
              
              
                ThemeHelper().gap(context, 0.03),
              
              
                Row(
                  children: [
                    const MediumText(text: "Location"),
                  ],
                ),
                   CountryStateCityPicker(
                    country: userCountry,
                    state: userState,
                    city: userCity,
                    dialogColor: Colors.grey.shade200,
                    textFieldDecoration: InputDecoration(
                      
                      labelStyle: GoogleFonts.nunitoSans(fontSize:12.0),
                      hintStyle: GoogleFonts.nunitoSans(fontSize:12.0,fontWeight:FontWeight.w500),
                      fillColor: Colors.transparent,
                      filled: true,
                      suffixIcon: const Icon(Icons.arrow_downward_rounded,size:20.0),
                      border: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.grey),
                borderRadius: BorderRadius.circular(20.0),
                      )
                      
                      )
                ),
              
                 ThemeHelper().gap(context, 0.03),
              
              
                    Row(
                      children: [
                        const MediumText(text: "Address"),
                      ],
                    ),
                    const SizedBox(height:5.0),
                    TextFormField(controller: addressController,
                   keyboardType: TextInputType.streetAddress,
                   style:inputStyle(),
                   decoration: InputDecoration( hintText: "Enter address"),
                   validator: (value){
                    if(value!.isEmpty){
                      return "please add address";
                    }
                    return null;
                   },
                   ),
              
                   ThemeHelper().gap(context, 0.03),
                     
                    Row(
                      children: [
                        const  MediumText(text: "Staff Size"),
                      ],
                    ),
                    const SizedBox(height: 5.0),
                    TextFormField(controller: staffSizeController,keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText:"Enter staff size",
                    ),
                    style:inputStyle(),
                    validator: (value){
                      if(value!.isEmpty){
                        return "please enter your staff Size";
                      }
                    },
                    ),

                    ThemeHelper().gap(context, 0.03),
              
              
                    Row(
                      children: [
                        const MediumText(text: "License Type"),
                      ],
                    ),
                Container(
                  width: double.maxFinite,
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
              value:licenseType,
              items: licenseTypeList.map((item){
                return DropdownMenuItem(child: Text("$item",style:GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0)),value:item);
              }).toList(), 
              onChanged: (value){
                setState(() {
                  licenseType = value;
                });
              }
              ),
                    )
                  ),
              
              
              
                 licenseType == "Image" ? SizedBox(
                  child:   _licenseFile != null ? Column(
                    children: [
                      Container(
                            width:double.maxFinite,
                       height : MediaQuery.of(context).size.height * 0.2,
                      margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.02),
                            decoration:BoxDecoration(
                               borderRadius:BorderRadius.circular(8.0),
                               border:Border.all(color:Constants().primaryBackground),
                              image:DecorationImage(image:MemoryImage(_newlicenseFile!),fit: BoxFit.cover)
                            ),
                           
                          ),

                          ThemeHelper().gap(context,0.02),
                    ],
                  ): const SizedBox(),
                 ) : const SizedBox(),


              
              
              
                   licenseType == "Document" ?  TextFormField(
                    style:inputStyle(),
                     readOnly:  true,
                     onTap:(){
                     pickfile();
                     },
                  
                     decoration:InputDecoration(
                                 hintText:"$fileName",
                                 border:InputBorder.none,
                      
                     )
                   ) : SizedBox(
                    child: licenseType == "Image" ?  TextFormField(
                      readOnly:  true,
                      style:inputStyle(),
                      onTap:(){
                     _pickLicenseImage();
                      },
                      
                      decoration:InputDecoration(
                                  hintText:"Select license image",
                                  border:InputBorder.none,
                      )
                    ) : const SizedBox()
                  ),


                  ThemeHelper().gap(context, 0.02),
              
              
              
              
                    SizedBox(
                      width:double.maxFinite,
                      child: BlocConsumer<OrganizationBloc,OrganizationStates>(
                        builder:(context,state){
                          if(state is CreatingOrganization){
                            return BigButton(context, text: "Save Profile", pressed: (){
                      }, isLoading:true);
                          }else{
                         return   BigButton(context, text: "Save Profile", pressed: (){
                        createOrganization();
                      }, isLoading: false);
                          }
                        }, 
                        listener: (context,state) async{
                          if(state is CreateOrganizationError){
                            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                          }else if(state is CreateOrganizationSuccess){
                            await context.read<DirectorDashboardBloc>().updateOrganization(state.organization);
                            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => OrganizationProfile()),(route) => false);
                          }

                        })
                    ),
              
                    ThemeHelper().gap(context, 0.02)
                ],
              ),
            ),
          ),
        ),
      )
    );
  }
}