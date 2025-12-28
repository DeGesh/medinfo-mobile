import 'dart:typed_data';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/modal_top.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/user_circular_image.dart';
import 'package:degesh/common/widgets/user_mediumname.dart';
import 'package:degesh/data/models/booking_appointment.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/user/booking/blocs/appointment_details_bloc.dart';
import 'package:degesh/presentation/user/booking/blocs/appointment_methods_bloc.dart';
import 'package:degesh/presentation/user/booking/states/appointment_details_states.dart';
import 'package:degesh/presentation/user/booking/states/appointment_methods_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:signature/signature.dart';

class DisplayAppointmentDetails extends StatefulWidget {
  final BookingAppointment appointment;
  const DisplayAppointmentDetails({super.key,required this.appointment});

  @override
  State<DisplayAppointmentDetails> createState() => _DisplayAppointmentDetailsState(appointment);
}

class _DisplayAppointmentDetailsState extends State<DisplayAppointmentDetails> {
  BookingAppointment? appointment;
  _DisplayAppointmentDetailsState(this.appointment);
  bool showStartButton = false;
  final TextEditingController recommendationController = TextEditingController();
  final TextEditingController prescriptionController = TextEditingController();
  bool saveSignature = false;
  Uint8List? exportedSignature;
  final SignatureController signatureController = SignatureController(
    penStrokeWidth: 3,
    penColor: Colors.black,
    exportBackgroundColor: Colors.grey
  );

  final GlobalKey<FormState> recommendationKey = GlobalKey<FormState>();
  final GlobalKey<FormState> prescriptionKey = GlobalKey<FormState>();



  @override
  void initState() {
    super.initState();
    context.read<AppointmentDetailsBloc>().validateAppointment(appointment!);
   
  }

activateAppointment() async{
await showDialog(context: context, 
  builder: (BuildContext context){
   return StatefulBuilder(builder: (BuildContext context,setstate){
      return AlertDialog(
      title: MediumText(text:"Activate Appointment"),
      content:Text("Are you sure you want to activate this appointment"),
      actions: [
      BlocConsumer<AppointmentMethodsBloc,AppointmentMethodsStates>(
        builder: (context,state){
          if(state is ActivatingAppointment){
            return  TextButton(onPressed: () async{}, child:Text("Activating...",style:GoogleFonts.nunitoSans(color:Colors.green,fontSize:12.0,fontWeight:FontWeight.w500)));
          }else{
            return  TextButton(onPressed: () async{
              final activateBloc = context.read<AppointmentMethodsBloc>();
              activateBloc.activateAppointment(appointment!);
            }, child:Text("Activate",style:GoogleFonts.nunitoSans(color:Colors.green,fontWeight:FontWeight.w500,fontSize:13.0)));
          }
        }, 
        listener: (context,state) async{
          if(state is ActivateAppointmentError){
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
          }else if(state is ActivateAppointmentSuccess){
           final appointmentBloc = context.read<AppointmentDetailsBloc>();
          await appointmentBloc.validateAppointment(state.appointment);
            setstate((){
             appointment = state.appointment;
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


 updateRecommendation() async{
  await showModalBottomSheet(
    isDismissible: true,
    isScrollControlled: true,
    context: context, builder: (BuildContext context){
    return StatefulBuilder(builder: (BuildContext context,setstate){
      return Padding(
        padding: EdgeInsets.only(bottom:MediaQuery.of(context).viewInsets.bottom),
        child: Container(
          height:MediaQuery.of(context).size.height * 0.5,
          padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.05,vertical: 10.0),
          child: Form(
            key:recommendationKey,
            child: Column(
              children: [
                const ModalTop(),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [MediumText(text: "Recommendation/Note")],
                ),
                const SizedBox(height:20.0),
                TextFormField(
                  controller: recommendationController,
                  minLines: 2,
                  maxLines: 10,
                style:inputStyle(),
                  decoration:InputDecoration(
                    hintText:appointment!.staffRecommendation,
                  ),
                  validator:(value){
                    if(value!.isEmpty){
                      return "please add at least 2 line for the recommendation";
                    }
                    return null;
                  }
                ),
                    
                ThemeHelper().gap(context, 0.02),

                SizedBox(width:double.maxFinite,
                child: BlocConsumer<AppointmentMethodsBloc,AppointmentMethodsStates>(builder: (context,state){
                  if(state is SavingRecommendation){
                    return   BigButton(context, text: "Submit", pressed: () async{}, isLoading: true);
                  }else{
                  return BigButton(context, text: "Submit", pressed: () async{
               if(!recommendationKey.currentState!.validate()){
                return;
               }else{
                recommendationKey.currentState!.save();
                final appointmentMethodsBloc = context.read<AppointmentMethodsBloc>();
                appointmentMethodsBloc.saveRecommendation(recommendationController.text, appointment!.id);
               }
              }, isLoading: false);
                  }
                },
                listener: (context,state) async{
                  if(state is SaveRecommendationError){
                    ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                    Navigator.pop(context);
                  }else if(state is SaveRecommendationSuccess){
                    await context.read<AppointmentDetailsBloc>().validateAppointment(state.appointment);
                    Navigator.pop(context);
                  }
                },
                ),)
              ],
            ),
          ),
        ),
      );
    });
  });
  setState((){});
 }



updatePrescription() async{
  await showModalBottomSheet(
    isDismissible: true,
    isScrollControlled: true,
    context: context, builder: (BuildContext context){
    return StatefulBuilder(builder: (BuildContext context,setstate){
      return Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Container(
          height:MediaQuery.of(context).size.height * 0.5,
          padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.05,vertical: 10.0),
          child: Form(
            key:prescriptionKey,
            child: Column(
              children: [
                const ModalTop(),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [MediumText(text: "Prescription")],
                ),
                const SizedBox(height:20.0),
                TextFormField(
                  controller: prescriptionController,
                  minLines: 2,
                  maxLines: 10,
                  style:inputStyle(),
                  decoration:InputDecoration(
                    hintText:appointment!.staffPrescription,
                  ),
                  validator: (value){
                    if(value!.isEmpty){
                      return "please 2 lines minimum of recommendation is needed";
                    }
                    return null;
                  },
                ),
            
                ThemeHelper().gap(context, 0.02),

                SizedBox(width:double.maxFinite,
                child: BlocConsumer<AppointmentMethodsBloc,AppointmentMethodsStates>(builder: (context,state){
                  if(state is SavingPrescrition){
                    return BigButton(context, text: "Submit", pressed: () async{}, isLoading: true);
                  }else{
                   return  BigButton(context, text: "Submit", pressed: () async{
                    if(!prescriptionKey.currentState!.validate()){
                      return;
                    }else{
                      prescriptionKey.currentState!.save();
                      final appointmentMethodsBloc = context.read<AppointmentMethodsBloc>();
                      appointmentMethodsBloc.savePrescription(prescriptionController.text, appointment!.id);
                    }
                   }, isLoading:false);
                  }
                },
                listener: (context,state) async{
                  if(state is SavePrescriptionError){
                    ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                    Navigator.pop(context);
                  }else if(state is SavePrescriptionSuccess){
                    await context.read<AppointmentDetailsBloc>().validateAppointment(state.appointment);
                    Navigator.pop(context);
                  }
                },
                ),
                )
              ],
            ),
          ),
        ),
      );
    });
  });
  setState((){});
 }


 
 updateAttendance() async{
  await showModalBottomSheet(
    isDismissible: true,
    isScrollControlled: true,
    context: context, builder: (BuildContext context){
    return StatefulBuilder(builder: (BuildContext context,setstate){
      return Container(
        height:MediaQuery.of(context).size.height * 0.8,
        padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.05,vertical: 10.0),
        child: Column(
          children: [
            const ModalTop(),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [MediumText(text: "Patient's Attendance Signature")],
            ),
            Row(
              children: [
                Expanded(
                  child:SmallText(text: "please sign your signature in the box below to confirm that the booking was successful") ,
                )
              ],
            ),
            const SizedBox(height:20.0),
            Container(
              height:MediaQuery.of(context).size.height * 0.4,
      margin:const EdgeInsets.only(bottom:35.0,top:10.0),
      padding:const EdgeInsets.only(left:10.0,right:10.0),
       decoration:BoxDecoration(
        borderRadius:BorderRadius.circular(20.0),
        border:Border.all(
          color:Colors.grey,width:1.0
        ),
        color:Colors.transparent
       ),
      child: Signature(
        controller: signatureController,
        width:double.maxFinite,
        height: MediaQuery.of(context).size.height * 0.3,
        backgroundColor: Colors.transparent,
      )
    ),

  TextButton(onPressed: (){
    signatureController.clear();
    setstate((){saveSignature = false;});
  }, child: const MediumText(text: "Clear")),

   

    SizedBox(
      width:double.maxFinite,
      child: BlocConsumer<AppointmentMethodsBloc,AppointmentMethodsStates>(
        builder:(context,state){
          if(state is SavingSignature){
            return BigButton(context, text: "Save", pressed: (){}, isLoading:true);
          }else{
            return BigButton(context, text: "Save", pressed: () async{
       if(signatureController.isEmpty){
          return false;
        }else{
            exportedSignature = await signatureController.toPngBytes();
            setstate((){});

        context.read<AppointmentMethodsBloc>().saveSignature(exportedSignature!, appointment!.id);
        }
            }, isLoading:false);
          }
        },
        listener:(context,state) async{
          if(state is SaveSignatureError){
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
          }else if(state is SaveSignatureSuccess){
             await context.read<AppointmentDetailsBloc>().validateAppointment(state.appointment);
             signatureController.clear();
             setstate((){
              exportedSignature = null;
             });
          }

        }
      ),
    )
          ],
        ),
      );
    });
  });
  setState((){});
 }



 



  
  


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: const MediumText(text: "Appointment Details"),
        centerTitle:  true,
      ),
      body:SafeArea(
        child: ListView(
          children: [
            ThemeHelper().gap(context,0.01),
            context.read<AuthBloc>().appUser.usertype == "Personal User" ?  Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                
                children: [
                  const MediumText(text: "Health Personnel"),
                  CachedNetworkImage(
                    imageUrl: appointment!.staffId,
                    imageBuilder: (context,staffImage){
                      return CircleAvatar(
                        radius:30.0,
                        backgroundImage: staffImage,
                      );
                    },
                    ),
                    MediumText(text: "${appointment!.staffId}")
                ],
              ),
            ) :  Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                
                children: [
                  const MediumText(text: "Patient"),
                   UserCircularImage(id:appointment!.userId),
                    UserMediumName(id:appointment!.userId)
                ],
              ),
            ),

            ThemeHelper().gap(context, 0.01),

            BlocBuilder<AppointmentDetailsBloc,AppointmentDetailsStates>(builder: (context,state){
              if(state is PendingAppointment){

                //pending appointment
                return Container(
                    padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              decoration: ThemeHelper().containerDecoration(),
              child:Column(
                children: [
                   Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MediumText(text: "Date : ${state.pendingAppointment.date}"),
                      context.read<AuthBloc>().appUser.usertype == "Personal User" ? const SizedBox() :  Container(
                      child:IconButton(onPressed:(){
                        activateAppointment();
                      },icon:const Icon(Icons.key_sharp,color:Colors.green)),
                     )
                     
                    ],
                   ),
                  Row(
                    children: [
                      MediumText(text: "Time : ${state.pendingAppointment.time}"),
                    ],
                  ),
                   Row(
                        children: [
                                Text("Status:",style:GoogleFonts.nunitoSans(fontWeight:FontWeight.bold)), Text(' Pending',style:GoogleFonts.nunitoSans(fontWeight:FontWeight.bold,color:Colors.red))
                              ],
                     ),
                    context.read<AuthBloc>().appUser.usertype == "Personal User" ? const SizedBox() : Row(
                        children: [
                          Expanded(child: SmallText(text: "Click on the key icon to activate appointment,Note: the meeting is concluded once the patient give acknowledgement for the appointment"))
                        ],
                      )
                ],
              )
                );

                // end of pending appointment

              }else if(state is ActiveAppointment){
                //active appointment
                return Column(
                  children: [
                    //top

                    Container(
                    padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              decoration: ThemeHelper().containerDecoration(),
              child:Column(
                children: [
                   Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MediumText(text: "Date : ${state.activeAppointment.date}"), 
                    ],
                   ),
                  Row(
                    children: [
                      MediumText(text: "Time : ${state.activeAppointment.time}"),
                    ],
                  ),
                   Row(
                        children: [
                                Text("Status:",style:GoogleFonts.nunitoSans(fontWeight:FontWeight.bold)), Text('Active',style:GoogleFonts.nunitoSans(fontWeight:FontWeight.bold,color:Colors.orange))
                              ],
                     ),
                ],
              )
                ),
                    //end of top
                ThemeHelper().gap(context,0.01),
                    //recommendation
                 Container(
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              decoration: ThemeHelper().containerDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                       const MediumText(text: "Recommendation"),
                     context.read<AuthBloc>().appUser.usertype == "Personal User" ? const SizedBox() :  IconButton(onPressed: (){
                        updateRecommendation();
                       },icon:Icon(Icons.edit,color:Constants().primaryBackground))
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(child: SmallText(text: "${state.activeAppointment.staffRecommendation}")),
                    ],
                  )
                ],
              ),
            ),
                    //end of recommendation
                ThemeHelper().gap(context,0.01),

                    //prescrription

                 Container(
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              decoration: ThemeHelper().containerDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                       const MediumText(text: "Prescription"),
                     context.read<AuthBloc>().appUser.usertype == "Personal User" ? const SizedBox() :   IconButton(onPressed: (){
                        updatePrescription();
                       },icon:Icon(Icons.edit,color:Constants().primaryBackground))
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(child: SmallText(text: "${state.activeAppointment.staffPrescription}")),
                    ],
                  )
                ],
              ),
            ),

                    //end of prescription
            

                    //user acknowledgement
               ThemeHelper().gap(context, 0.01),
             Container(
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              decoration: ThemeHelper().containerDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                 Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                       const MediumText(text: "Patient's Attendance"),
                       context.read<AuthBloc>().appUser.usertype == "Personal User" ? const SizedBox() : IconButton(onPressed: (){
                        updateAttendance();
                       },icon:Icon(Icons.edit,color:Constants().primaryBackground))
                    ],
                  ),
                  state.activeAppointment.userAttendance != "" ? CachedNetworkImage(
                    imageUrl: state.activeAppointment.userAttendance,
                    imageBuilder: (context,signatureImage){
                      return Container(
                        width:double.maxFinite,
                        height:200.0,
                        decoration:BoxDecoration(
                          image:DecorationImage(image:signatureImage,fit:BoxFit.cover),
                          borderRadius:BorderRadius.circular(10.0),
                        )
                      );
                    },
                    ) : const SizedBox()
                ],
              ),
            )
                    //end of user acknowledgement





                  ],
                );


                //end of active appointment
              }
              
              
              
              else{
                return const SizedBox();
              }
            },),

          

            ThemeHelper().gap(context, 0.02)
          ],
        ),
      )
    );
  }
}