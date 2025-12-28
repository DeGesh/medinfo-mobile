import 'dart:io';
import 'dart:typed_data';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/bigtext.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/data/models/service.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/director/settings/blocs/add_service_bloc.dart';
import 'package:degesh/presentation/director/settings/blocs/services_bloc.dart';
import 'package:degesh/presentation/director/settings/states/add_service_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class AddOrganizationService extends StatefulWidget {
  const AddOrganizationService({super.key});

  @override
  State<AddOrganizationService> createState() => _AddOrganizationServiceState();
}

class _AddOrganizationServiceState extends State<AddOrganizationService> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
 bool isImageAdded = false;
 final _picker = ImagePicker();
 XFile? _imageFile;
 Uint8List? _newimageFile;
 Uint8List? displayImage;
ImagePicker imagePicker = ImagePicker();
final GlobalKey<FormState> formkey = GlobalKey<FormState>();
Organization? organization;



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


 addService() async{
  if(!formkey.currentState!.validate()){
    return ;
  }else{
    formkey.currentState!.save();
    final addServiceBloc = context.read<AddServiceBloc>();
    Service service = Service(id: DateTime.now().millisecondsSinceEpoch.toString(), 
    description: descriptionController.text, image: "", name: nameController.text, organizationId: organization!.id);
    if(_imageFile == null){
      addServiceBloc.addService(service: service);
    }else{
      addServiceBloc.addService(service: service,image: File(_imageFile!.path));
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
      backgroundColor: Color(0xFFFFFFFFF),
      appBar: AppBar(
     
        title: MediumText(text: "Add new service"),
        centerTitle: true,
      ),

      body:SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
          child: SingleChildScrollView(
            child: Form(
              key:formkey,
              child: Column(
                children: [
                  ThemeHelper().gap(context, 0.03),
                  const BigText(text: "New service"),
                  Row(
                    children: [
                      Expanded(
                        // ignore: prefer_interpolation_to_compose_strings
                        child:  SmallText(text: "Fill the details below to add a new service for " + organization!.name),
                      )
                    ],
                  ),
              
                  const SizedBox(height:20.0),
                    _imageFile != null ? Center(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius:BorderRadius.circular(10.0),
                          image:DecorationImage(
                            image:MemoryImage(_newimageFile!),
                            fit:BoxFit.cover
                          )
                        ),
                        height: MediaQuery.of(context).size.height * 0.16,
                        width:double.maxFinite,
                        
                      )
                    ): const SizedBox(),
              
              
                      Row(
                        children: [
                          const MediumText(text: "Display Icon/image(optional)"),
                        ],
                      ),
                      const SizedBox(height:5.0),
                      TextFormField(
              readOnly:  true,
              onTap:(){
                _pickGallaryImage();
              },
              style:inputStyle(),
              decoration:InputDecoration(
                hintText:"Add image icon/image",
              )
                      ),
              
                      ThemeHelper().gap(context, 0.03),
              
                  Row(
                    children: [
                      const MediumText(text: "Service Name"),
                    ],
                  ),
                  const SizedBox(height:5.0),
                  TextFormField(
                    textCapitalization: TextCapitalization.words,
                    controller: nameController,
                    keyboardType:TextInputType.text,
                    style:inputStyle(),
                    decoration:InputDecoration(
                      hintText: "Enter service name",
                    ),
                    validator:(value){
                      if(value!.isEmpty){
              return "please add service name";
                      }
                      return null;
                    }
                    ),
              
                    ThemeHelper().gap(context, 0.03),
               
              
                  Row(
                    children: [
                      const MediumText(text: "Service description"),
                    ],
                  ),
                  const SizedBox(height:5.0),
                   TextFormField(
                     keyboardType: TextInputType.text,
                     controller: descriptionController,
                      maxLines: 10,
                      minLines: 1,
                     style:inputStyle(),
                     decoration:InputDecoration(
                       hintText:"service description",
                     ),
                     validator: (value){
                      if(value!.isEmpty){
              return "please add service description";
                      }
                      return null;
                     },
                   ),


                   ThemeHelper().gap(context,0.03),
              
              
                  SizedBox(
                    width:double.maxFinite,
                    child: BlocConsumer<AddServiceBloc,AddServiceStates>(
                      builder: (context,state){
                        if(state is AddingService){
                          return BigButton(context, text: "Add Service", pressed: (){
                    }, isLoading: true);
                        }else{
                          return BigButton(context, text: "Add Service", pressed: (){
                      addService();
                    }, isLoading: false);
                        }
                      }, listener:(context,state) async{
                         if(state is AddServiceError){
                          ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                         }else if(state is AddServiceSuccess){
                          final serviceBloc = context.read<ServicesBloc>();
                         await serviceBloc.addToService(state.service);
                          ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("service added successfully"));
                         }
                      }),
                  ),
              
                ThemeHelper().gap(context, 0.05)
                ],
              ),
            ),
          ),
        ),
      )
    );
  }
}