import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/general/serviceproviders/blocs/staff_details_bloc.dart';
import 'package:degesh/presentation/general/serviceproviders/states/staff_details_states.dart';
import 'package:degesh/presentation/user/chat/pages/personnal_chat.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';


class StaffDetails extends StatefulWidget {
  final AppUser staffUserDetails;
  final Staff staff;
  const StaffDetails({super.key,required this.staffUserDetails,required this.staff});

  @override
  State<StaffDetails> createState() => _StaffDetailsState(staffUserDetails,staff);
}

class _StaffDetailsState extends State<StaffDetails> {
  AppUser? staffUserDetails;
  Staff? staff;
  _StaffDetailsState(this.staffUserDetails,this.staff);
  AppUser? user;

  




 @override
 void initState() {
    super.initState();
    setState(() {
      user = context.read<AuthBloc>().appUser;
    });
    final staffDetailsBloc = context.read<StaffDetailsBloc>();
    staffDetailsBloc.getStaffDetails(staff!.id);
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: MediumText(text:staffUserDetails!.name.toUpperCase()),
      ),

      body:SafeArea(
        child: ListView(
          children: [
            ThemeHelper().gap(context,0.005),
            Container(
              
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 20.0),
              child: Column(
                children: [
                  Center(
                    child:staffUserDetails!.image == "no image" ? Container(
                      decoration:BoxDecoration(
                        border:Border.all(color:Constants().primaryBackground,width:2.0),
                        shape:BoxShape.circle
                      ),
                      child: const CircleAvatar(
                        radius: 80.0,
                        child: Icon(Icons.person),
                      ),
                    ) : CachedNetworkImage(
                      imageUrl: staffUserDetails!.image,
                      imageBuilder: (context,professionalImage){
                        return Container(
                            decoration:BoxDecoration(
                        border:Border.all(color:Constants().primaryBackground,width:2.0),
                        shape:BoxShape.circle
                      ),
                      child: CircleAvatar(
                        radius: 80.0,
                        backgroundImage: professionalImage,
                      ),
                        );
                      },
                      ),
                  ),
                   ThemeHelper().gap(context,0.01),
                  MediumText(text: staffUserDetails!.name.toUpperCase()),
                  SmallText(text: staff!.specialization),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.star,color:Colors.orange,size: 20),
                      SmallText(text: "${staff!.rating}(${staff!.reviews} reviews)")
                    ],
                  ),

                  ThemeHelper().gap(context, 0.02),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap:() async{
                          await FlutterPhoneDirectCaller.callNumber(staffUserDetails!.phone);
                        },
                        child: Container(
                          padding: ThemeHelper().widgetPadding(horizontal: 10.0, vertical: 10.0),
                          decoration:BoxDecoration(
                            borderRadius:BorderRadius.circular(10.0),
                            color:Colors.purple,
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.call,color:Color(0xFFFFFFFF),size: 20),
                              //SizedBox(width:10.0),
                              //LightText(text: 'Call')
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(width:30.0),

                       GestureDetector(
                        onTap: (){
                         if(user!.usertype == "Personal User"){
                            Navigator.push(context,MaterialPageRoute(builder:(context) => PersonnelChat(staff: {"staff_id" : staffUserDetails!.uid})));
                         }
                        },
                        child: Container(
                          padding: ThemeHelper().widgetPadding(horizontal: 10.0, vertical: 10.0),
                          decoration:BoxDecoration(
                            borderRadius:BorderRadius.circular(10.0),
                            color:Constants().primaryBackground,
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.message,color:Color(0xFFFFFFFF),size: 20.0),
                              //SizedBox(width:10.0),
                              //LightText(text: 'Message')
                            ],
                          ),
                        ),
                      ),

                     
                    ],
                  )
                ],
              ),
            ),

            ThemeHelper().gap(context, 0.005),

            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 20.0),
              child: Column(
                children: [
                  const Row(
                    children: [
                      MediumText(text: "About"),
                    ],
                  ),

                  Row(
                    children: [
                      Expanded(child: SmallText(text: staff!.about + "."))
                    ],
                  )
                ],
              ),
            ),

            ThemeHelper().gap(context,0.005),

            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 20.0),
              child: Column(
                children: [
                  const Row(
                    children: [
                      MediumText(text: "Education History")
                    ],
                  ),


           BlocBuilder<StaffDetailsBloc,StaffDetailsStates>(builder: (context,state){
            if(state is GettingStaffDetails){
              return const SizedBox();
            }else if(state is GetStaffDetailsError){
              return ErrorPage(message: state.message);
            }else if(state is GetStaffDetailsSuccess){
              if(state.staffEducation.isEmpty){
                return const MediumText(text: "Staff has not added any education history");
              }else{
                     return Column(
                children:state.staffEducation.map((edulist){
                   return Container(
                      margin:const EdgeInsets.symmetric(vertical: 10.0),
                      child:  Row(
                            children: [
                              Expanded(
                                child: SmallText(text: "${edulist.institution} ${edulist.from} - ${edulist.to}"),
                              )
                            ],
                          ),
                    );
                }).toList()
              );
              }
            }else{
              return const SizedBox();
            }
           })

        
                ],
              ),
            ),

            ThemeHelper().gap(context, 0.005),

            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 20),
              child: Column(
                children: [
                 const Row(
                    children: [
                      MediumText(text: "Work Experience"),
                    ],
                  ),
                 BlocBuilder<StaffDetailsBloc,StaffDetailsStates>(
                  builder: (context,state){
                    if(state is GettingStaffDetails){
                      return const SizedBox();
                    }else if(state is GetStaffDetailsError){
                      return ErrorPage(message: state.message);
                    }else if(state is GetStaffDetailsSuccess){
                      if(state.workExperience.isEmpty){
                         return Container(
                padding:const EdgeInsets.only(top:40.0),
                child: const Center(
                  child: SmallText(text: "No work experience is set yet"),
                ),
              );
                      }else{
                         return Column(
                  children: state.workExperience.map((experience){
                      return Container(
                    margin:const EdgeInsets.symmetric(vertical: 10.0),
                    child: Row(
                            children: [
                              Expanded(
                                child: SmallText(text: "${experience.institution} ${experience.from} - ${experience.to} ${experience.position}"),
                              )
                            ],
                          ),
                  );
                  }).toList(),
                );
                      }
                    }else{
                      return const SizedBox();
                    }
                  })
                ],
              ),
            ),

            ThemeHelper().gap(context, 0.005),


            
            Container(
              
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15, vertical: 20),
              child: Column(
                children: [
                 const Row(
                    children: [
                      MediumText(text: "Schedule"),
                    ],
                  ),
                  BlocBuilder<StaffDetailsBloc,StaffDetailsStates>(
                    builder: (context,state){
                      if(state is GettingStaffDetails){
                        return const SizedBox();
                      }else if(state is GetStaffDetailsError){
                        return ErrorPage(message: state.message);
                      }else if(state is GetStaffDetailsSuccess){
                        if(state.staffSchedules.isEmpty){
                          return const SmallText(text: "No schedule for staff set yet");
                        }else{
                            return Column(
                   children: state.staffSchedules.map((schedule){
                    return GestureDetector(child: Container(
                      margin:const EdgeInsets.symmetric(vertical: 10.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SmallText(text: "${schedule.day.toUpperCase()}  ${schedule.timeFrom.toUpperCase()} - ${schedule.timeTo.toUpperCase()}"),
                              context.read<AuthBloc>().appUser.usertype == "Organization" ? IconButton(onPressed: (){
                               // deleteSchedule(schedule["schedule_id"]);
                              }, icon: const Icon(Icons.cancel,color:Colors.black)) : const SizedBox()
                            ],
                          ),
                    ));
                   }).toList(),
                );
                        }
                      }else{
                        return const SizedBox();
                      }
                    })
                ],
              ),
            ),

            ThemeHelper().gap(context, 0.03)
          ],
        ),
      )
    );
  }
}