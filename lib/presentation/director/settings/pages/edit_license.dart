import 'dart:io';
import 'dart:typed_data';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/organization.dart';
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

class EditLicense extends StatefulWidget {
  const EditLicense({super.key});

  @override
  State<EditLicense> createState() => _EditLicenseState();
}

class _EditLicenseState extends State<EditLicense> {
     bool isImageAdded = false;
 final _picker = ImagePicker();

 XFile? _imageFile;
 Uint8List? _newimageFile;
 Uint8List? displayImage;
 XFile? _licenseFile;
 Uint8List? _newlicenseFile;
 Uint8List? licenseImage;
ImagePicker imagePicker = ImagePicker();
bool isLoading = false;
 String? fileName = "Select license document";
 dynamic fileSize;
 String? fileError;
 File? _file;
   dynamic licenseType = "Select license type";
  List licenseTypeList = [
    "Select license type","Document","Image"
  ];
Organization? organization;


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

 




  uploadLicense () async{

         if(licenseType == "Select license type"){
          ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("Select license type"));
         }else{
          if(licenseType == "Image" && _licenseFile == null){
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("select image license"));
          }else if(licenseType == "Document" && _file == null){
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("Add license document"));
          }else{
         final organizationBloc = context.read<OrganizationBloc>();
        if(licenseType == "Image"){
         organizationBloc.updateOrganizationLicense(organization: organization!, licenseType: licenseType, license:File(_licenseFile!.path));
            }else if(licenseType == "Document"){
                    organizationBloc.updateOrganizationLicense(organization: organization!, licenseType: licenseType, license:_file!);
     
            }
          }
         }
  }

   @override
   void initState() {
    super.initState();
   setState(() {
     organization = context.read<DirectorDashboardBloc>().organizationData;
   });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: const MediumText(text:"Update License"),
        centerTitle: true,
      ),
      body:SafeArea(
        child: ListView(
          children: [
             ThemeHelper().gap(context, 0.01),
            

            
            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding:ThemeHelper().widgetPadding(horizontal: 20.0, vertical: 20.0),
   
              child: Column(
                children: [
                  Row(
                children: [
                  Expanded(
                    child: SmallText(text: "Please select a liense type to update license"),
                  )
                ],
              ),
                   const Row(
                     children: [
                       MediumText(text: "License Type"),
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
          value:licenseType,
          items: licenseTypeList.map((item){
            return DropdownMenuItem(child: Text("$item",style:GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w900,fontSize:14.0)),value:item);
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
                   height : MediaQuery.of(context).size.height * 0.3,
                  margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.02),
                        decoration:BoxDecoration(
                           border:Border.all(color:Constants().primaryBackground),
                           borderRadius: BorderRadius.circular(6.0),
                          image:DecorationImage(image:MemoryImage(_newlicenseFile!),fit: BoxFit.cover)
                        ),
                       
                      ),

                      ThemeHelper().gap(context, 0.02)
      ],
    ): const SizedBox(),
   ) : const SizedBox(),



     licenseType == "Document" ?  TextFormField(
       readOnly:  true,
       onTap:(){
         pickfile();
       },
       style:inputStyle(),
       decoration:InputDecoration(
         hintText:"$fileName",
         border:InputBorder.none,
       )
     ) : SizedBox(
      child: licenseType == "Image" ?        TextFormField(
        readOnly:  true,
        onTap:(){
          _pickLicenseImage();
        },
        style:inputStyle(),
        decoration:InputDecoration(
          hintText:"Select license image",
          border:InputBorder.none,
        )
      ) : const SizedBox()
    ),


   ThemeHelper().gap(context, 0.03),

                SizedBox(
                  width:double.maxFinite,
                  child:BlocConsumer<OrganizationBloc,OrganizationStates>(
                    builder: (context,state){
                      if(state is UpdatingLicense){
                     return  BigButton(context, text: "Update License", pressed: (){}, isLoading:true);
                      }else{
                  return BigButton(context, text: "Update License", pressed: (){
                   uploadLicense();
                  }, isLoading:false);
                      }
                    }, 
                    listener:(context,state) async{
                      if(state is UpdateLicenseError){
                        ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                      }else if(state is UpdateLicenseSuccess){
                        final directorDashboardBloc = context.read<DirectorDashboardBloc>();
                        await directorDashboardBloc.updateOrganization(state.organization);
                        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => OrganizationProfile()),(route) => false);
                      }
                    }),
                )
                ],
              ),
            )

          ],
        ),
      )
    );
  }
}