import 'dart:io';
import 'dart:typed_data';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:country_state_city_pro/country_state_city_pro.dart';
import 'package:csc_picker/csc_picker.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/bigtext.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/director/settings/blocs/organization_bloc.dart';
import 'package:degesh/presentation/director/settings/pages/organization_profile.dart';
import 'package:degesh/presentation/director/settings/states/organization_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class EditOrganization extends StatefulWidget {
  const EditOrganization({super.key});

  @override
  State<EditOrganization> createState() => _EditOrganizationState();
}

class _EditOrganizationState extends State<EditOrganization> {
 final TextEditingController nameController = TextEditingController();
 final TextEditingController addressController = TextEditingController();
 final TextEditingController staffSizeController = TextEditingController();
 CollectionReference organizations = FirebaseFirestore.instance.collection("organizations");
 bool isImageAdded = false;
 final _picker = ImagePicker();
 File? _image;
 XFile? _imageFile;
 Uint8List? _newimageFile;
 PickedFile? _pickedFile;
 Uint8List? displayImage;
ImagePicker imagePicker = ImagePicker();
 final TextEditingController userCountry = TextEditingController();
  final TextEditingController userState = TextEditingController();
  final TextEditingController userCity = TextEditingController();
  Organization? organization;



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


 updateOrganization() async{
  final organizationBloc = context.read<OrganizationBloc>();
     var data = {
      "name" : nameController.text,
      "country" : userCountry.text,
      "state" : userState.text,
      "city" : userCity.text,
      "address" : addressController.text,
      "staffSize" : staffSizeController.text
     };

     if(_imageFile == null){
      organizationBloc.updateOrganizationProfile(organizationId: organization!.id, data: data);
     }else{
      organizationBloc.updateOrganizationProfile(logo: File(_imageFile!.path), oldLogo: organization!.logo,  organizationId: organization!.id, data: data);
     }

   

  
  
 }



   @override
  initState(){
    super.initState();
    setState(() {
      organization = context.read<DirectorDashboardBloc>().organizationData;
    });
    setState(() {
       nameController.text = organization!.name;
    addressController.text = organization!.address;
    staffSizeController.text = organization!.staffSize.toString();
    });
   
  }





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
       appBar:AppBar(
        title: MediumText(text: "Update Organization/Hospital"),
      ),
      body:SafeArea(
        child: Container(
          padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
          child: ListView(
            children: [
              SizedBox(height:MediaQuery.of(context).size .height * 0.05),
              const BigText(text: "Organization/Hostpital Update"),
              const Row(
                children: [
                  Expanded(child: SmallText(text: "Fill up the details below to Update your organization/hospital profile")),
                ],
              ),

            const SizedBox(height:20.0),

            
                _imageFile != null ?CircleAvatar(
                  radius:60.0,
                  backgroundImage: MemoryImage(_newimageFile!),
                ):  Container(
                    child: CachedNetworkImage(
                      imageUrl: organization!.logo,
                      imageBuilder: (context,ImageProvider){
                        return CircleAvatar(
                          radius:60.0,
                          backgroundImage: ImageProvider,
                        );
                      },
                      ),
                  ),

             const MediumText(text: "Display Logo"),
             const SizedBox(height:5.0),
              TextFormField(
                readOnly:  true,
                onTap:(){
                  _pickGallaryImage();
                },
                style:TextStyle(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0,fontFamily: Constants().font),
                decoration:InputDecoration(
                  hintText:"Add Logo",
                  border:InputBorder.none,
                  hintStyle: TextStyle(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0,fontFamily: Constants().font)
                )
              ),

            ThemeHelper().gap(context, 0.03),

           const MediumText(text: "Name"),
           const SizedBox(height:5.0),
            TextFormField(
              style:inputStyle(),
              decoration: InputDecoration(
                hintText:"Enter Organization/hospital name"
              ),
              controller: nameController,keyboardType: TextInputType.text
              ),

              
              ThemeHelper().gap(context, 0.03),
           

            const MediumText(text: "Location"),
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


                const MediumText(text: "Address"),
                const SizedBox(height:5.0),
                TextFormField(
                  style:inputStyle(),
                  controller: addressController,keyboardType: TextInputType.streetAddress),

                ThemeHelper().gap(context, 0.03),
                 
                const  MediumText(text: "Staff Size"),
                const SizedBox(height:5.0),
                TextFormField(
                  controller: staffSizeController,keyboardType: TextInputType.number,
                  style:inputStyle()
                  ),

                  ThemeHelper().gap(context,0.03),

                 BlocConsumer<OrganizationBloc,OrganizationStates>(
                  builder: (context,state){
                    if(state is UpdatingOrganization){
                      return   BigButton(context, text: "Update Profile", pressed: (){
                }, isLoading: true);
                    }else{
                      return   BigButton(context, text: "Update Profile", pressed: (){
                  updateOrganization();
                }, isLoading: false);
                    }
                  }, 
                  listener:(context,state) async{
                    if(state is UpdateOrganizationError){
                      ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                    }else if(state is UpdateOrganizationSuccess){
                      final directorDashboardBloc = context.read<DirectorDashboardBloc>();
                      await directorDashboardBloc.updateOrganization(state.organization);
                      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => OrganizationProfile()), (route) => false);
                    }
                  }),
                ThemeHelper().gap(context, 0.04)
            ],
          ),
        ),
      )
    );
  }
}