import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/director/patients/blocs/find_patients_bloc.dart';
import 'package:degesh/presentation/director/patients/pages/patient_profile.dart';
import 'package:degesh/presentation/director/patients/states/find_patients_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class FindPatients extends StatefulWidget {
  const FindPatients({super.key});

  @override
  State<FindPatients> createState() => _FindPatientsState();
}

class _FindPatientsState extends State<FindPatients> {
  bool loadPage = false;
  List searchTerms = ["Search Users By","Country","State/Province","City"];
  dynamic searchTerm = "Search Users By";
final TextEditingController countryController = TextEditingController();
final TextEditingController cityController = TextEditingController();
final TextEditingController stateController = TextEditingController();


 


    



     /* displayUsersByState() {
 if(stateController.text.isEmpty){
    setState(() {
      isSearching = false;
    });
  }else{
    List result = [];
     result = users2.where((user) => user["state"].toLowerCase()  == stateController.text.toLowerCase()).toList();
    setState(() {
      searchedUsers = result;
      isSearching = true;
    });
  }
}*/



 /* displayUsersByCity() {
 if(cityController.text.isEmpty){
    setState(() {
      isSearching = false;
    });
  }else{
    List result = [];
     result = users2.where((user) => user["city"].toLowerCase()  == cityController.text.toLowerCase()).toList();
    setState(() {
      searchedUsers = result;
      isSearching = true;
    });
  }
}*/


  @override
  initState(){
    super.initState();
    context.read<FindPatientsBloc>().getUsers(context.read<DirectorDashboardBloc>().organizationData.id);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: const MediumText(text:"Users"),
        centerTitle: true,
      
      ),

      body: BlocBuilder<FindPatientsBloc,FindPatientsStates>(
        builder: (context,state){
          if(state is GettingUsers){
            return ThemeHelper().pageLoader();
          }else if(state is GetUsersError){
            return ErrorPage(message: state.message);
          }else if(state is GetUsersSuccess){
            if(state.users.isEmpty){
              return ErrorPage(message: "No users found");
            }else{
              return ListView.builder(
                itemCount: state.users.length,
                itemBuilder: (context,index){
                  final AppUser user = state.users[index];
                  return GestureDetector(
                  onTap:(){
                    //Navigator.push(context,MaterialPageRoute(builder:(context) => PatientProfile(user:user)));
                  },
                  child: Container(
                    margin:EdgeInsets.only(top:10.0) ,
                    decoration: ThemeHelper().containerDecoration(),
                    padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
                    child: ListTile(
                      leading:SizedBox(
                        width:MediaQuery.of(context).size.width * 0.3,
                        child:user.image == "no image" ? CircleAvatar(child:Icon(Icons.person,size:30.0),radius:30.0) :  CachedNetworkImage(
                          imageUrl: user.image,
                          imageBuilder:(context,userImage){
                            return CircleAvatar(
                              radius:30.0,
                              backgroundImage: userImage,
                            );
                          }
                          ),
                      ),
            
                        title:Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MediumText(text: user.name),
                            MediumText(text: user.country),
                            SmallText(text: user.city),
                            MediumText(text: user.state)
                          ],
                        )
                    ),
                  ),
                );
                });
            }

          }else if(state is SearchUsers){
              if(state.users.isEmpty){
                return ErrorPage(message: "No Result Found");
              }else{
                return ListView.builder(
                itemCount: state.users.length,
                itemBuilder: (context,index){
                  final AppUser user = state.users[index];
                  return GestureDetector(
                  onTap:(){
                    //Navigator.push(context,MaterialPageRoute(builder:(context) => PatientProfile(user:user)));
                  },
                  child: Container(
                    margin:EdgeInsets.only(top:10.0,bottom:MediaQuery.of(context).size.height * 0.12) ,
                    decoration: ThemeHelper().containerDecoration(),
                    padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
                    child: ListTile(
                      leading:SizedBox(
                        width:MediaQuery.of(context).size.width * 0.3,
                        child:user.image == "no image" ? CircleAvatar(child:Icon(Icons.person)) :  CachedNetworkImage(
                          imageUrl: user.image,
                          imageBuilder:(context,userImage){
                            return CircleAvatar(
                              radius:30.0,
                              backgroundImage: userImage,
                            );
                          }
                          ),
                      ),
            
                        title:Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MediumText(text: user.name),
                            MediumText(text: user.country),
                            SmallText(text: user.city),
                            MediumText(text: user.state)
                          ],
                        )
                    ),
                  ),
                );
                });
              }
          }else{
            return const SizedBox();
          }
        },
      ),

     bottomSheet:BlocBuilder<FindPatientsBloc,FindPatientsStates>(
      builder:(context,state){
        if(state is GetUsersSuccess){
          return  Container(
        height:MediaQuery.of(context).size.height * 0.1,
        padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.05,vertical: 10.0),
        decoration:const BoxDecoration(
         color:Color(0xFFFFFFFF)
        ),

        child:searchTerm == "Search Users By" ? Container(
          padding:const EdgeInsets.only(left:10.0,right:10.0),
       decoration:BoxDecoration(
        borderRadius:BorderRadius.circular(20.0),
        border:Border.all(
          color:Colors.grey,width:1.0
        ),
        color:Colors.black12
       ),
          width:double.maxFinite,
          child: DropdownButtonHideUnderline(
            child: DropdownButton(
              value:searchTerm,
             // disabledHint: Text("Filter Bookings",style:TextStyle(fontFamily: Constants().font,fontSize:14.0,fontWeight:FontWeight.bold,color:Colors.black)),
              items: searchTerms.map((data){
                return  DropdownMenuItem(value:"$data",child: Text("$data",style:TextStyle(fontFamily: Constants().font,color:Colors.black,fontWeight:FontWeight.w900,fontSize:14.0)));
              }).toList(), onChanged: (value){
              setState((){
                searchTerm = value;
              }); 
             
               }),
          ),
        ) : Container(
          child:searchTerm == "Country" ? Row(
            children: [
              Container(
                padding:const EdgeInsets.symmetric(horizontal:10.0,vertical: 5.0),
                decoration:BoxDecoration(
                  borderRadius:BorderRadius.circular(16.0),
                  border:Border.all(color:Colors.grey,width:1.0),
                   color:Colors.black12
                ),
                width:MediaQuery.of(context).size.width * 0.7,
                child:DropdownButtonHideUnderline(
        child: DropdownButton(
          value:state.country,
          items: state.countries.map((item){
            return DropdownMenuItem(value:item,child: MediumText(text: "$item"));
          }).toList(), 
          onChanged: (value) async{
            await context.read<FindPatientsBloc>().setCountry(value!);
            await context.read<FindPatientsBloc>().searchUsersByCountry(context.read<FindPatientsBloc>().country);
          }
          ),
      )
              ),

              const SizedBox(width:10.0),

              Container(
                //padding:const EdgeInsets.all(1.0),
                decoration:BoxDecoration(
                  shape:BoxShape.circle,
                  color:Constants().primaryBackground
                ),
                child: IconButton(
                  onPressed:(){
                    setState((){
                      searchTerm = "Search Users By";
                     
                    });
                  },
                  icon:const Icon(Icons.cancel,color:Color(0xFFFFFFFF))
                ),
              )
            ],
          ) : Row(
            children: [
              Container(
                width:MediaQuery.of(context).size.width * 0.7,
          padding:const EdgeInsets.only(left:10.0,right:10.0),
       decoration:BoxDecoration(
        borderRadius:BorderRadius.circular(20.0),
        border:Border.all(
          color:Colors.grey,width:1.0
        ),
        color:Colors.black12
       ),
         
          child:searchTerm == "City" ? TextFormField(
                  onChanged: (value){
                   // displayUsersByCity();
                  },
                  style:TextStyle(color:Colors.black,fontSize:14.0,fontWeight:FontWeight.bold,fontFamily: Constants().font),
                   controller :cityController,
                   decoration:InputDecoration(
                    border:InputBorder.none,
                    hintText: "Enter City name",
                    hintStyle: TextStyle(color:Colors.black,fontSize:14.0,fontWeight:FontWeight.bold,fontFamily: Constants().font)
                   )
                ) : TextFormField(
                  onChanged: (value){
                    //displayUsersByState();
                  },
                  style:TextStyle(color:Colors.black,fontSize:14.0,fontWeight:FontWeight.bold,fontFamily: Constants().font),
                   controller :stateController,
                   decoration:InputDecoration(
                    border:InputBorder.none,
                    hintText: "Enter State/Province",
                    hintStyle: TextStyle(color:Colors.black,fontSize:14.0,fontWeight:FontWeight.bold,fontFamily: Constants().font)
                   )
                ) ,
        ),

        const SizedBox(width:10.0),

          Container(
                //padding:const EdgeInsets.all(1.0),
                decoration:BoxDecoration(
                  shape:BoxShape.circle,
                  color:Constants().primaryBackground
                ),
                child: IconButton(
                  onPressed:(){
                    setState((){
                      searchTerm= "Search Users By";
                    });
                  },
                  icon:const Icon(Icons.cancel,color:Color(0xFFFFFFFF))
                ),
              )
            ],
          )
        )
      );
        }else{
          return const SizedBox();
        }
      }
     )

    );
  }
}