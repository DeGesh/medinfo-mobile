import 'dart:io';
import 'dart:typed_data';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/bigtext.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/service.dart';
import 'package:degesh/presentation/director/settings/blocs/add_service_bloc.dart';
import 'package:degesh/presentation/director/settings/blocs/services_bloc.dart';
import 'package:degesh/presentation/director/settings/states/add_service_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class OrganizationService extends StatefulWidget {
  final Service service;
  final int serviceIndex;
  const OrganizationService({super.key,required this.service,required this.serviceIndex});

  @override
  State<OrganizationService> createState() => _OrganizationServiceState(service,serviceIndex);
}

class _OrganizationServiceState extends State<OrganizationService> {
   Service? service;
  int? serviceIndex;
   _OrganizationServiceState(this.service,this.serviceIndex);
    bool isLoading = false;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
   CollectionReference services = FirebaseFirestore.instance.collection("services");
 bool isImageAdded = false;
 final _picker = ImagePicker();
 File? _image;
 XFile? _imageFile;
 Uint8List? _newimageFile;
 PickedFile? _pickedFile;
 Uint8List? displayImage;
ImagePicker imagePicker = ImagePicker();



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


 updateService() async{
  final addServiceBloc = context.read<AddServiceBloc>();
      Map<String,dynamic> data = {"image" : "","name" : nameController.text,"description": descriptionController.text};
  if(_imageFile == null){
    addServiceBloc.updateService(data: data, service: service!, serviceIndex: serviceIndex!);
  }else{
    addServiceBloc.updateService(data: data, service: service!, serviceIndex: serviceIndex!,image: File(_imageFile!.path));
  }
 }


 @override
 void initState() {
    super.initState();
    setState(() {
      nameController.text = service!.name;
      descriptionController.text = service!.description;
    });
  }
 
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar(
        title: MediumText(text: "update ${service!.name}"),
        centerTitle: true,
      ),

      body:SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
          child: ListView(
            children: [
              ThemeHelper().gap(context, 0.03),
              const BigText(text: "Update service"),
              Row(
                children: [
                  Expanded(
                    // ignore: prefer_interpolation_to_compose_strings
                    child:  SmallText(text: "Fill the details below to update " + service!.name),
                  )
                ],
              ),

              const SizedBox(height:20.0),
                _pickedFile != null ? Center(
                  child: Image(image:MemoryImage(_newimageFile!),width: 100,),
                ): SizedBox(
                  child:service!.image == "" ? const SizedBox() : CachedNetworkImage(
                    imageUrl: service!.image,
                    imageBuilder: (context,ImageProvider){
                      return Image(image:ImageProvider,width: 50,);
                    },
                    ),
                ),


        const MediumText(text: "Display Icon/image"),
        const SizedBox(height: 5.0),
        TextFormField(
          readOnly:  true,
          onTap:(){
            _pickGallaryImage();
          },
          style:inputStyle(),
          decoration:InputDecoration(
            hintText:"Add image icon/image",
            border:InputBorder.none,
          )
        ),

        ThemeHelper().gap(context, 0.03),

    const MediumText(text: "Service Name"),
    TextFormField(
      textCapitalization: TextCapitalization.words,
      controller: nameController,keyboardType:TextInputType.text,
    style:inputStyle(),
    decoration:InputDecoration(
      hintText: "Enter service name",
    )
    ),

    ThemeHelper().gap(context, 0.03),
 

    const MediumText(text: "Service description"),
    const SizedBox(height:5.0),
     TextFormField(
       keyboardType: TextInputType.text,
       controller: descriptionController,
        maxLines: 10,
        minLines: 1,
       style:inputStyle(),
       decoration:InputDecoration(
         hintText:"service description",
         border:InputBorder.none,
        
       )
     ),

     ThemeHelper().gap(context,0.03),


   BlocConsumer<AddServiceBloc,AddServiceStates>(
    builder:(context,state){
      if(state is UpdatingService){
        return  BigButton(context, text: "Update Service", pressed: (){
    }, isLoading: true);
      }else{
        return  BigButton(context, text: "Update Service", pressed: (){
      updateService();
    }, isLoading:false);
      }
    }, 
    listener: (context,state) async{
      if(state is UpdateServiceError){
        ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
      }else if(state is UpdateServiceSuccess){
        final serviceBloc = context.read<ServicesBloc>();
        await serviceBloc.updateService(state.service, state.serviceIndex);
        ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("Service updated successfully"));
      }
    }),

  ThemeHelper().gap(context, 0.05)
            ],
          ),
        ),
      )



    );
  }
}