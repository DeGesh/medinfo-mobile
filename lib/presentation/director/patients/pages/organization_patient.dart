import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/patients.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/director/patients/blocs/director_patient_bloc.dart';
import 'package:degesh/presentation/director/patients/pages/patient_appointments.dart';
import 'package:degesh/presentation/director/patients/pages/patient_bookings.dart';
import 'package:degesh/presentation/director/patients/pages/patient_health_records.dart';
import 'package:degesh/presentation/director/patients/states/director_patient_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';


class OrganizationPatient extends StatefulWidget {
  final Patients patient;
  const OrganizationPatient({super.key,required this.patient});

  @override
  State<OrganizationPatient> createState() => _OrganizationPatientState(patient);
}

class _OrganizationPatientState extends State<OrganizationPatient> {
  Patients? patient;
  _OrganizationPatientState(this.patient);
  






  @override
  void initState() {
    super.initState();
     context.read<DirectorPatientBloc>().getPatientDetails(patient!.userId);
  }
  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
      
          title: MediumText(text: patient!.name.toUpperCase()),
          centerTitle: true,
        ),


        body:BlocBuilder<DirectorPatientBloc,DirectorPatientStates>(
          builder:(context,state){
            if(state is GettingPatientDetails){
              return ThemeHelper().pageLoader();
            }else if(state is GetPatientError){
              return ErrorPage(message: state.message);
            }else if(state is GetPatientSuccess){
              return SafeArea(
          child: ListView(
            children: [
              Stack(
                children: [
                  CachedNetworkImage(
                    imageUrl: state.userDetails.image,
                    imageBuilder: (context,patientImage){
                      return  Container(
                    height: MediaQuery.of(context).size.height * 0.5,
                    width : double.maxFinite,
                    decoration: BoxDecoration(
                      image:DecorationImage(image:patientImage,fit:BoxFit.cover)
                    ),
                   );
                    },
                    ),

                    Container(
                      width:double.maxFinite,
                      margin:EdgeInsets.only(top:MediaQuery.of(context).size.height * 0.4,left: MediaQuery.of(context).size.width * 0.02,right:MediaQuery.of(context).size.width * 0.02),
                      decoration: ThemeHelper().containerDecoration3(),
                      padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                      child: 
                          Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      MediumText(text: state.userDetails.name.toUpperCase()),
                                      MediumText(text: state.userDetails.country),
                                      MediumText(text: state.userDetails.state),
                                      MediumText(text: state.userDetails.city),
                                        MediumText(text: state.userDetails.phone),
                                      MediumText(text: state.userDetails.email)
                                    ],
                                  ),
                              
                               context.read<AuthBloc>().appUser.usertype != "Organization" ? const SizedBox() :   Column(
                                    children: [
                                      GestureDetector(
                                        onTap:() async{
                                           await FlutterPhoneDirectCaller.callNumber(state.userDetails.phone);
                                        },
                                        child: Container(
                                          padding:const EdgeInsets.all(10.0),
                                          decoration:BoxDecoration(
                                            borderRadius:BorderRadius.circular(15.0),
                                            color:Constants().primaryBackground
                                          ),
                                          child: const Icon(Icons.call,color:Color(0xFFFFFFFF)),
                                        ),
                                      ),
                              
                                        ThemeHelper().gap(context,0.015),
                                       GestureDetector(
                                        onTap:(){
                                         // Navigator.push(context,MaterialPageRoute(builder:(context) => UserChat(user: user!)));
                                        },
                                         child: Container(
                                          padding:const EdgeInsets.all(10.0),
                                          decoration:BoxDecoration(
                                            borderRadius:BorderRadius.circular(15.0),
                                            color:Colors.red
                                          ),
                                          child: const Icon(Icons.chat,color:Color(0xFFFFFFFF)),
                                                                               ),
                                       )
                                    ],
                                  )
                                ],
                              ),

                              ThemeHelper().gap(context, 0.02),
                         context.read<AuthBloc>().appUser.usertype != "Organization" ? const SizedBox() : Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  GestureDetector(
                                    onTap: (){
                                     Navigator.push(context,MaterialPageRoute(builder:(context) => PatientBookings(patient: patient!)));
                                    },
                                    child:Column(
                                    children: [
                                      Icon(Icons.calendar_month,color:Constants().primaryBackground),
                                      const SmallText(text: "Bookings")
                                    ],
                                  ),
                                  ),


                                 GestureDetector(
                                    onTap: (){
                                      Navigator.push(context,MaterialPageRoute(builder:(context) => PatientAppointments(patient: patient!)));
                                    },
                                    child:Column(
                                    children: [
                                      Icon(Icons.calendar_view_week_rounded,color:Constants().primaryBackground),
                                      const SmallText(text: "Appointments")
                                    ],
                                  ),
                                  ) ,

                                    GestureDetector(
                                    onTap: () async{
                                     var consent  = await FirebaseFirestore.instance.collection("consents").where("user_id",isEqualTo:patient!.userId).where("organization_id",isEqualTo: context.read<DirectorDashboardBloc>().organizationData.id).get();
                                     if(consent.size > 0){
                                       Navigator.push(context,MaterialPageRoute(builder:(context) => PatientHealthRecords(patient: patient!)));
                                     }else{
                                      ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("User has not granted you access to their health records"));
                                     }
                                    },
                                    child:Column(
                                    children: [
                                      Icon(Icons.calendar_month,color:Constants().primaryBackground),
                                      const SmallText(text: "Health Records")
                                    ],
                                  ),
                                  )     
                                
                                
                                ],
                              )
                            ],
                          ),

                     
                    )
                ],
              )
            ],
          ),
        );
            }else{
              return const SizedBox();
            }
          }
        )
    );
  }
}