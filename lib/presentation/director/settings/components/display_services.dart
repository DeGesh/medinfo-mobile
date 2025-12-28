import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/service.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/director/settings/blocs/add_service_bloc.dart';
import 'package:degesh/presentation/director/settings/blocs/services_bloc.dart';
import 'package:degesh/presentation/director/settings/pages/edit_service.dart';
import 'package:degesh/presentation/director/settings/states/add_service_states.dart';
import 'package:degesh/presentation/director/settings/states/services_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DisplayServices extends StatefulWidget {
  final String organizationId;
  const DisplayServices({super.key,required this.organizationId});
  
  @override
  State<DisplayServices> createState() => _DisplayServicesState(organizationId);
}

class _DisplayServicesState extends State<DisplayServices> {
  String? organizationId;
  _DisplayServicesState(this.organizationId);
  Service? activeService;
  int? indexOfService;


  confirmDelete() async{
await showDialog(context: context, 
  builder: (BuildContext context){
   return StatefulBuilder(builder: (BuildContext context,setstate){
      return AlertDialog(
      title: MediumText(text:"Confirm Delete"),
      content:Text("Are you sure you want to delete this service"),
      actions: [
      BlocConsumer<AddServiceBloc,AddServiceStates>(
        builder: (context,state){
          if(state is DeleteingService){
            return  TextButton(onPressed: () async{}, child:Text("Deleting...",style:GoogleFonts.nunitoSans(color:Colors.red,fontSize:12.0,fontWeight:FontWeight.w500)));
          }else{
            return  TextButton(onPressed: () async{
              final deleteServiceBloc = context.read<AddServiceBloc>();
              deleteServiceBloc.deleteService(activeService!,indexOfService!);
            }, child:Text("Delete",style:GoogleFonts.nunitoSans(color:Colors.red,fontWeight:FontWeight.w500,fontSize:13.0)));
          }
        }, 
        listener: (context,state) async{
          if(state is DeleteServiceError){
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
          }else if(state is DeleteServiceSuccess){
           final servicesBloc = context.read<ServicesBloc>();
          await servicesBloc.removeService(state.serviceIndex);
            setstate((){
              activeService = null;
             indexOfService = null;
            });

            Navigator.pop(context);
          }
        }) ,
        TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text("Cancel",style:GoogleFonts.nunitoSans(color:Colors.green,fontWeight:FontWeight.w500,fontSize:13.0)))
      ],
    );
   });
  }
  );
  setState((){});
}


 @override
 void initState() {
    super.initState();
    final serviceBloc = context.read<ServicesBloc>();
    serviceBloc.getServices(organizationId!);

  }







  @override
  Widget build(BuildContext context) {
    return SizedBox(
     child:SingleChildScrollView(
      child: BlocBuilder<ServicesBloc,ServicesStates>(builder: (context,state){
        if(state is GettingServices){
          return const SizedBox();
        }else if(state is GetServicesError){
          return  ErrorPage(message: state.message);
        }else if(state is GetServicesSuccess){
          if(state.services.isEmpty){
             return Container(
              margin:const EdgeInsets.only(top:10.0),
              padding:ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
              decoration: ThemeHelper().containerDecoration(),
              child: const Row(
                children: [
                  Expanded(
                    child: MediumText(text: "You have no service record, click on the add service button to add service"),
                  )
                ],
              ),
            );
          }else{
            return Column(
            children: state.services.map((service){
               if(context.read<AuthBloc>().appUser.usertype == "Personal User"){
                return Container();
               }else if(context.read<AuthBloc>().appUser.usertype == "Organization"){
                 return Container(
                  width:double.maxFinite,
                  margin:const EdgeInsets.symmetric(vertical:5.0),
                  decoration:ThemeHelper().containerDecoration(),
                  child: Column(
                    children: [
                      ListTile(
                        leading:SizedBox(
                          width:100,
                          child:service.image == "" ? CircleAvatar(
                            radius:25,
                            child: Icon(Icons.room_service),
                          ) : CachedNetworkImage(
                            imageUrl: service.image,
                            imageBuilder:(context,imageProvider){
                              return Container(
                                width:80.0,height: 90.0,
                                decoration: BoxDecoration(
                                  image:DecorationImage(image: imageProvider,fit:BoxFit.cover),
                                  borderRadius:BorderRadius.circular(5.0)
                                ),
                              );
                            } ,
                            ),
                        ),
                      
                        title: MediumText(text: service.name.toUpperCase()),
                      
                        subtitle: SmallText(text: service.description),
                      ),
                      

                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                            children: [IconButton(onPressed: (){
                             Navigator.push(context,MaterialPageRoute(builder:(context) => OrganizationService(service: service,serviceIndex:state.services.indexOf(service))));
                            }, icon: Image(image:AssetImage(AppImages.editIcon),width:20.0)),
                            IconButton(onPressed: (){
                              setState(() {
                                activeService = service;
                                indexOfService = state.services.indexOf(service);
                              });
                              confirmDelete();
                            }, icon: Image(image:AssetImage(AppImages.deleteIcon),width:20.0))
                            ],
                           )
                    ],
                  ),
              );
               }else{
                return Container(
                decoration:ThemeHelper().containerDecoration(),
                 width:double.maxFinite,
                  margin:const EdgeInsets.symmetric(vertical:2.5),
                  child: Column(
                    children: [
                      ListTile(
                        leading:SizedBox(
                          width:100,
                          child: service.image == "" ? CircleAvatar(
                            radius:25,
                            child: Icon(Icons.room_service),
                          ) : CachedNetworkImage(
                            imageUrl: service.image,
                            imageBuilder:(context,serviceImage){
                              return Container(
                                height:80.0,
                                width:90.0,
                                decoration:BoxDecoration(
                                  image:DecorationImage(image: serviceImage,fit:BoxFit.cover),
                                  borderRadius: BorderRadius.circular(6)
                                )
                              );
                            } ,
                            ),
                        ),
                      
                        title: MediumText(text: service.name),
                      
                        subtitle: SmallText(text: service.description),
                      ),
                      const SizedBox(height:10.0),

                     
                    ],
                  ),
              );
               }
            }).toList()
           );
          }
        }else{
          return const SizedBox();
        }
      }),
     )



    );
  }
}