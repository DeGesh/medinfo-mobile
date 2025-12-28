import 'dart:io';
import 'dart:typed_data';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/error_display.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/pdf_viewer.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/success_display.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/director/dashboard/components/director_menu.dart';
import 'package:degesh/presentation/director/settings/pages/create_organization.dart';
import 'package:degesh/presentation/director/settings/pages/edit_license.dart';
import 'package:degesh/presentation/director/settings/pages/edit_organization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';


class OrganizationProfile extends StatefulWidget {
  const OrganizationProfile({super.key});

  @override
  State<OrganizationProfile> createState() => _OrganizationProfileState();
}

class _OrganizationProfileState extends State<OrganizationProfile> {
  var provider;
   bool isImageAdded = false;
 final _picker = ImagePicker();
 File? _image;
 XFile? _imageFile;
 Uint8List? _newimageFile;
 PickedFile? _pickedFile;
 Uint8List? displayImage;
ImagePicker imagePicker = ImagePicker();
Organization? organization;



 Future<void> _pickGallaryImage() async{
  _pickedFile = await _picker.getImage(source: ImageSource.gallery);
  _imageFile = await _picker.pickImage(source:  ImageSource.gallery);
  Uint8List? img = await _imageFile!.readAsBytes();
   //print(img);
  if(_pickedFile != null){
    setState(() {
      _image = File(_pickedFile!.path);
      isImageAdded = true;
      _newimageFile = img;
    });
  }else{
    setState(() {
      isImageAdded = false;
    });
  }
 }

  uploadLicense () async{
    /*
      if(isLoading == true){
        return false;
      }else{
        setState(() {
          isLoading = true;
        });

         var imageUploadResponse = await FirebaseService().uploadImage(File(_imageFile!.path));
       if(imageUploadResponse["status"] == true){
        var imageurl = imageUploadResponse["imageurl"];
        await organization.doc(provider.userId).update({
          "license" : imageurl
        });
        
         provider.updateLicense(imageurl);
         ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("license uploaded successfully"));

       }else{
        var message = imageUploadResponse["message"];
        ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(message));
       }



        setState(() {
          isLoading = false;
        });
      }
      */
  }


  @override
  void initState() {
    super.initState();
    setState((){
      organization = context.read<DirectorDashboardBloc>().organizationData;
    });
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:const MediumText(text: "Organization Profile"),
        centerTitle: true,
      ),

      drawer: const DirectorMenu(hiddenRoute: "organization profile"),

      body:context.read<DirectorDashboardBloc>().organizationData.name == '' ? SafeArea(
        child: Container(
           padding:EdgeInsets.symmetric(vertical :10.0,horizontal: MediaQuery.of(context).size.width * 0.02),
           child: Column(
            children: [
              Container(
                padding:const EdgeInsets.symmetric(horizontal: 15.0,vertical: 10.0),
                decoration:BoxDecoration(
                  borderRadius:BorderRadius.circular(15.0),
                color:const Color(0xFFFFFFFF),
                
                ),

                child: Column(
                  children: [
                    const Row(
                      children: [
                        Expanded(child: MediumText(text: "You have not set up an organization profile,please click on the create organization button below to create profie"),),
                      ],
                    ),
                       const SizedBox(height:20.0),

                       Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                         children: [
                           ElevatedButton(
                            style:ElevatedButton.styleFrom(
                              backgroundColor: Constants().primaryBackground
                            ),
                            onPressed: (){
                              Navigator.push(context,MaterialPageRoute(builder:(context) => const CreateOrganization()));
                            }, child: Text("Create profile",style:TextStyle(color:const Color(0xFFFFFFFF),fontWeight:FontWeight.w400,fontSize:14.0,fontFamily: Constants().font))),
                         ],
                       )
                  ],
                ),

              )
            ],
           ),
        ),
      ) : Container(
        //padding:EdgeInsets.symmetric(horizontal:MediaQuery.of(context).size.width * 0.02),
        child: ListView(
          children: [
          SizedBox(height:MediaQuery.of(context).size.height * 0.02),
           organization!.license != '' ? SizedBox(
            child: organization!.status == "registered" ?  const SuccessDisplay(message: "Your organization details were sumitted successfully, you will be activated once your license and other information are validated and confirmed") : const SizedBox()
           ) :  const ErrorDisplay(message: "You have not added your license to your profile,please click on the license icon button below to upload your license image"),
          const SizedBox(height:2.0),
          Container(
            //margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.02),
            padding:const EdgeInsets.symmetric(vertical: 4.0,horizontal: 15.0),
            decoration:const BoxDecoration(
             // borderRadius:BorderRadius.circular(15.0),
              color:const Color(0xFFFFFFFF),
              
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MediumText(text: organization!.name),
               organization!.status != "confirmed" ? Container(
                child: organization!.status == "registered" ? IconButton(onPressed: (){
               Navigator.push(context,MaterialPageRoute(builder:(context) => const EditOrganization()));
               }, icon:Icon(Icons.edit,color:Constants().primaryBackground)): const SizedBox(),
               ) : const SizedBox()
              ],
            ),
          ),
           ThemeHelper().gap(context,0.01),
           Container(
            decoration:ThemeHelper().containerDecoration(),
            padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
               Row(
                  children: [
                    Icon(Icons.verified,color:Constants().primaryBackground),
                    const MediumText(text: " Verification Status")
                  ],
                ),

                organization!.status == "registered" ? Text("Pending",style:GoogleFonts.nunitoSans(fontWeight:FontWeight.bold,color:Colors.red)) : Checkbox(value: true, onChanged: (value){})
              ],
            ),
           ),
           ThemeHelper().gap(context,0.01),
          Container(
             //margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.02),
            decoration: ThemeHelper().containerDecoration(),
            padding:ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
      
            child: Column(
              children: [
                 Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const MediumText(text: "Specialization"),
                    MediumText(text: organization!.specialization)
                  ],
                ),
                const SizedBox(height:20.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const MediumText(text: "Country"),
                    MediumText(text: organization!.country)
                  ],
                ),
                const SizedBox(height:20.0),
      
                 Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const MediumText(text: "State"),
                    MediumText(text: organization!.state)
                  ],
                ),
                const SizedBox(height:20.0),
      
                  Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const MediumText(text: "City"),
                    MediumText(text:organization!.city)
                  ],
                ),
                const SizedBox(height:20.0),
      
      
                 Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MediumText(text: "Address"),
                    MediumText(text: organization!.address)
                  ],
                ),
                const SizedBox(height:20.0),
      
      
                 Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MediumText(text: "Staff Size"),
                    MediumText(text: organization!.staffSize.toString() + ' staffs')
                  ],
                ),
                const SizedBox(height:20.0),
      
              ],
            ),
          ),
      
          ThemeHelper().gap(context,0.01),
      
           Container(
            // margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.02),
            decoration: ThemeHelper().containerDecoration(),
            padding:ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
            child: Column(
              children: [
                MediumText(text: "Display Logo"),
                const SizedBox(height:20.0),
      
                CachedNetworkImage(
                  imageUrl: organization!.logo,
                  imageBuilder: (context,ImageProvider){
                    return CircleAvatar(
                      radius:60.0,
                      backgroundImage: ImageProvider,
                    );
                  },
                  )
              ],
            ),
           ),
      
           ThemeHelper().gap(context,0.01),
      
           Container(
            // margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.02),
            decoration:ThemeHelper().containerDecoration(),
            padding:ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: organization!.licenseType == "image" ? MainAxisAlignment.center : MainAxisAlignment.spaceBetween,
                  children: [
                    MediumText(text: "License"),
                    organization!.license == "image" ? const SizedBox() : const MediumText(text: "Click to view")
                  ],
                ),
                const SizedBox(height:20.0),
               
      
                organization!.license == '' ? Container(
                   child: _pickedFile != null ? Container(
                  width:double.maxFinite,
             height : MediaQuery.of(context).size.height * 0.4,
            margin: EdgeInsets.symmetric(vertical: 20.0),
                  decoration:BoxDecoration(
                      borderRadius:BorderRadius.circular(10.0),
                     border:Border.all(color:Constants().primaryBackground),
                    image:DecorationImage(image:MemoryImage(_newimageFile!),fit: BoxFit.cover)
                  ),
                 
                ):const SizedBox()
                ):
                Container(
                  child: organization!.licenseType != "Image" ? GestureDetector(
                    onTap:(){
                     // print(provider.organizationLicense);
                      Navigator.push(context,MaterialPageRoute(builder:(context) => PdfDisplay(url: organization!.license)));
                    },
                    child: Image(image:AssetImage(AppImages.pdfIcon),width:100.0),
                  ) :  Container(
                        width:double.maxFinite,
                        height:MediaQuery.of(context).size.height * 0.4,
                        decoration: BoxDecoration(
                          borderRadius:BorderRadius.circular(10.0),
                          image:DecorationImage(image:NetworkImage(organization!.license),fit:BoxFit.cover)
                        ),
                      )
                    
                    
                    
                ),
      
      
      
                  const SizedBox(height:20.0),
      
                  organization!.status == "registered" ?  GestureDetector(
                   onTap:(){
                   Navigator.push(context,MaterialPageRoute(builder:(context) => const EditLicense()));
                   },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SmallText(text: "Change License"),
                      Image(image:AssetImage(AppImages.editIcon),width:30.0)
                     ],
                  ),
                ): const SizedBox(),
      
      
                _pickedFile != null ? BigButton(context, text: "Upload License", pressed: (){
                  uploadLicense();
                }, isLoading: false) : const SizedBox()
              ],
            ),
           ),
      
      
           ThemeHelper().gap(context,0.1),
          ],
        ),
      ),

     // bottomSheet:DirectorBottomSheet(routeString: "account")
    );
  }
}