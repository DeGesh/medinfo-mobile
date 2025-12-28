

import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/data/models/patients.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/director/dashboard/components/director_menu.dart';
import 'package:degesh/presentation/director/patients/blocs/director_patient_bloc.dart';
import 'package:degesh/presentation/director/patients/blocs/director_patients_bloc.dart';
import 'package:degesh/presentation/director/patients/components/patients_card.dart';
import 'package:degesh/presentation/director/patients/pages/find_patient_home.dart';
import 'package:degesh/presentation/director/patients/states/director_patient_states.dart';
import 'package:degesh/presentation/director/patients/states/director_patients_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';


class OrganizationPatientRecords extends StatefulWidget {
  const OrganizationPatientRecords({super.key});

  @override
  State<OrganizationPatientRecords> createState() => _OrganizationPatientRecordsState();
}

class _OrganizationPatientRecordsState extends State<OrganizationPatientRecords> {

List searchTerms = ["search Patient","Name","City"];
dynamic searchTerm = "search Patient";
final TextEditingController nameController = TextEditingController();
final TextEditingController cityController = TextEditingController();

getPatients() async{
 final patientsBloc = context.read<DirectorPatientsBloc>();
 patientsBloc.getPatients(context.read<DirectorDashboardBloc>().organizationData.id);
}






 


 @override
 initState(){
  super.initState();
  getPatients();
 }



 _OrganizationPatientRecordsState();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
      
        title:const MediumText(text: "Patient records"),
        centerTitle: true,
        actions:[
          IconButton(
            icon:Icon(Icons.person_add_alt,color: Colors.white),
            onPressed:(){
              Navigator.push(context, MaterialPageRoute(builder:(context) => const FindPatientHome()));
            }
          )
        ]
      ),

      drawer:const DirectorMenu(hiddenRoute: "patients"),

      body:BlocBuilder<DirectorPatientsBloc,DirectorPatientsStates>(
        builder: (context,state){
          if(state is GettingPatients){
            return ThemeHelper().pageLoader();
          }else if(state is GetPatientsError){
            return ErrorPage(message: state.message);
          }else if(state is GetPatientsSuccess){
            if(state.patients.isEmpty){
              return ErrorPage(message: "No patients record");
            }else{
              return ListView.builder(
                   itemCount: state.patients.length,
                   itemBuilder: (context,index){
                    Patients patient = state.patients[index];
                   // BlocProvider.of<DirectorPatientBloc>(context).getPatientDetails(patient.userId);
                    return PatientsCard(patient: patient,user: context.read<DirectorPatientsBloc>().users[index]);
                   },
              );
            }
          }else if(state is SearchPatients){
            if(state.patients.isEmpty){
              return ErrorPage(message: "Result not found");
            }else{
              return ListView(
                children: state.patients.map((patient){
                  return BlocBuilder<DirectorPatientBloc,DirectorPatientStates>(
                     builder: (context,state){
                      if(state is GetPatientSuccess){
                        return PatientsCard(patient: patient,user: state.userDetails);
                      }else{
                        return const SizedBox();
                      }
                     },
                    );
                }).toList(),
              );
            }

          }else{
            return const SizedBox();
          }
        },
      ),
 //start of bottomsheet
 bottomSheet:BlocBuilder<DirectorPatientsBloc,DirectorPatientsStates>(builder: (context,state){
  if(state is GetPatientsSuccess || state is SearchPatients){
    return Container(
        height:MediaQuery.of(context).size.height * 0.1,
        padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.05,vertical: 10.0),
        decoration:const BoxDecoration(
         color:Color(0xFFFFFFFF)
        ),

        child:searchTerm == "search Patient" ? Container(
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
             // disabledHint: Text("Filter Bookings",style:TextStyle(fontSize:14.0,fontWeight:FontWeight.bold,color:Colors.black)),
              items: [
               DropdownMenuItem(value:"search Patient",child: Text("search Patient By",style:GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:14.0))),
              DropdownMenuItem(value:"Name",child: Text("Name",style:GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0))),
              DropdownMenuItem(value:"City",child: Text("City",style:GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0))),

            ], onChanged: (value){
              setState((){
                searchTerm = value;
              }); 
             
               }),
          ),
        ) : Container(
          child:searchTerm == "Name" ? Row(
            children: [
              Container(
              
                width:MediaQuery.of(context).size.width * 0.7,
                child:TextFormField(
                  onChanged: (value){
                     context.read<DirectorPatientsBloc>().displayPatientsByName(value);
                  },
                  style:inputStyle(),
                   controller :nameController,
                   decoration:InputDecoration(
                    border:InputBorder.none,
                    hintText: "e.g Michael Holmes",
                   
                   )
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
                      searchTerm = "search Patient";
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
        
         
          child:TextFormField(
                  onChanged: (value){
                      context.read<DirectorPatientsBloc>().displayPatientsByCity(value);
                  },
                  style:inputStyle(),
                   controller :nameController,
                   decoration:InputDecoration(
                    border:InputBorder.none,
                    hintText: "e.g New York",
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
                      searchTerm= "search Patient";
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
 })

 //end of bottomsheet
    
    );
  }
}