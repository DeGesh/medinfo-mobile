
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/modal_top.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/education.dart';
import 'package:degesh/data/models/schedule.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/data/models/work_experience.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/director/staffs/blocs/director_staff_details_bloc.dart';
import 'package:degesh/presentation/director/staffs/blocs/director_staff_schedule_bloc.dart';
import 'package:degesh/presentation/director/staffs/blocs/staff_bloc.dart';
import 'package:degesh/presentation/director/staffs/states/director_staff_schedule_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';


class StaffTabbar extends StatefulWidget {
  final Staff staffDetails;
   final   List<WorkExperience> staffExperience;
   final List<Schedule> staffSchedules;
  final  List<Education> staffEducation;
  const StaffTabbar({super.key,required this.staffDetails,required this.staffEducation,required this.staffExperience,required this.staffSchedules});

  @override
  State<StaffTabbar> createState() => _StaffTabbarState(staffDetails,staffExperience,staffEducation,staffSchedules);
}

class _StaffTabbarState extends State<StaffTabbar> {
   Staff staffDetails;
   List<WorkExperience> staffExperience;
   List<Schedule> staffSchedules;
   List<Education> staffEducation;
  _StaffTabbarState(this.staffDetails,this.staffExperience,this.staffEducation,this.staffSchedules);
  Schedule? activeSchedule;
  int? activeScheduleIndex;


  confirmDelete() async{
await showDialog(context: context, 
  builder: (BuildContext context){
   return StatefulBuilder(builder: (BuildContext context,setstate){
      return AlertDialog(
      title: MediumText(text:"Confirm Delete"),
      content:Text("Are you sure you want to delete this staff schedule"),
      actions: [
      BlocConsumer<DirectorStaffScheduleBloc,DirectorStaffScheduleStates>(
        builder: (context,state){
          if(state is DeletingStaffSchedule){
            return  TextButton(onPressed: () async{}, child:Text("Deleting...",style:GoogleFonts.nunitoSans(color:Colors.red,fontSize:12.0,fontWeight:FontWeight.w500)));
          }else{
            return  TextButton(onPressed: () async{
              final deleteBloc = context.read<DirectorStaffScheduleBloc>();
              deleteBloc.deleteSchedule(activeSchedule!,activeScheduleIndex!);
            }, child:Text("Delete",style:GoogleFonts.nunitoSans(color:Colors.red,fontWeight:FontWeight.w500,fontSize:13.0)));
          }
        }, 
        listener: (context,state) async{
          if(state is DeleteStaffScheduleError){
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
          }else if(state is DeleteStaffScheduleSuccess){
           final staffBloc = context.read<DirectorStaffDetailsBloc>();
          await staffBloc.removeSchedule(state.scheduleIndex);
            setstate((){
              activeSchedule = null;
              activeScheduleIndex = null;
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


List days = ["Monday","Tuesday","Wednesday","Thursday","Friday","Saturday","Sunday"];
List times = ["12 Midnight","1 AM","2 AM","3 AM","4 AM","5 AM","6 AM","7 AM","8 AM","9 AM","10 AM","11 AM",
"12 Noon","1 PM","2 PM","3 PM","4 PM","5 PM","6 PM","7 PM","8 PM","9 PM","10 PM","11 PM"];
dynamic day = "Monday";
dynamic timeStarts = "12 Midnight";
dynamic timeEnds = "12 Midnight";
bool isLoading = false;







addSchedule() async{
  await showModalBottomSheet(
    isDismissible: true,
    isScrollControlled: true,
    context: context, builder: (BuildContext context){
    return StatefulBuilder(builder: (BuildContext context,setstate){
      return Container(
        height: MediaQuery.of(context).size.height * 0.9,
        padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04,vertical: 10.0),
        child: ListView(
          children: [
            const ModalTop(),
            ThemeHelper().gap(context,0.02),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [MediumText(text:"Add staff schedule below")],
            ),
            ThemeHelper().gap(context, 0.03),

              const Row(
                children: [
                  Expanded(
                    child: MediumText(text: "Note: Adding a staff schedule for the first time automatically activates the staff profile and make the staff eligable for booking by users, please check that the staff profile is satisfied before adding the staff schedule for the first time"),
                  )
                ],
              ),
            ThemeHelper().gap(context, 0.05),

             const MediumText(text: "Week day"),
            Container(
      margin:const EdgeInsets.only(bottom:35.0,top:10.0),
      padding:const EdgeInsets.only(left:10.0,right:10.0),
       decoration:BoxDecoration(
        borderRadius:BorderRadius.circular(20.0),
        border:Border.all(
          color:Colors.grey,width:1.0
        ),
        color:Colors.black12
       ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton(
          value:day,
          items: days.map((item){
            return DropdownMenuItem(child: Text("$item",style:TextStyle(fontFamily: Constants().font,color:Colors.black,fontWeight:FontWeight.w900,fontSize:14.0)),value:item);
          }).toList(), 
          onChanged: (value){
            setstate(() {
              day = value;
            });
          }
          ),
      )
    ),


      const MediumText(text: "Schedule start time"),
            Container(
      margin:const EdgeInsets.only(bottom:35.0,top:10.0),
      padding:const EdgeInsets.only(left:10.0,right:10.0),
       decoration:BoxDecoration(
        borderRadius:BorderRadius.circular(20.0),
        border:Border.all(
          color:Colors.grey,width:1.0
        ),
        color:Colors.black12
       ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton(
          value:timeStarts,
          items: times.map((item){
            return DropdownMenuItem(child: Text("$item",style:TextStyle(fontFamily: Constants().font,color:Colors.black,fontWeight:FontWeight.w900,fontSize:14.0)),value:item);
          }).toList(), 
          onChanged: (value){
            setstate(() {
              timeStarts = value;
            });
          }
          ),
      )
    ),



    const MediumText(text: "Schedule stop time"),
            Container(
      margin:const EdgeInsets.only(bottom:35.0,top:10.0),
      padding:const EdgeInsets.only(left:10.0,right:10.0),
       decoration:BoxDecoration(
        borderRadius:BorderRadius.circular(20.0),
        border:Border.all(
          color:Colors.grey,width:1.0
        ),
        color:Colors.black12
       ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton(
          value:timeEnds,
          items: times.map((item){
            return DropdownMenuItem(child: Text("$item",style:TextStyle(fontFamily: Constants().font,color:Colors.black,fontWeight:FontWeight.w900,fontSize:14.0)),value:item);
          }).toList(), 
          onChanged: (value){
            setstate(() {
              timeEnds = value;
            });
          }
          ),
      )
    ),

  BigButton(context, text: "Add Schedule", pressed: () async{
    /*
    if(isLoading == true){
      return false;
    }else{
      setstate((){
        isLoading = true;
      });

      try{
        //checking if the user has active schedule before;
        var schedules = await FirebaseFirestore.instance.collection("schedules").where('staff_id',isEqualTo: staffDetails["staff_id"]).get();
        if(schedules.size == 0){
            await FirebaseFirestore.instance.collection("staffs").doc(staffDetails["staff_id"]).update({
              "status" : "active"
            });
           var scheduleId = FirebaseService().generateUid();
          await FirebaseFirestore.instance.collection('schedules').doc(scheduleId).set({
            "staff_id": staffDetails["staff_id"],
            "schedule_id" : scheduleId,
            "day" : day,
            "time_from" : timeStarts,
            "time_to" : timeEnds
          });

          //getting the notification
          var notificationdetails = await FirebaseFirestore.instance.collection("director_notifications").where("director_id",isEqualTo: provider.userId).where("identification_id",isEqualTo: staffDetails['staff_id']).where("notification_type",isEqualTo: "staff profile update").get();
          if(notificationdetails.size > 0){
            await FirebaseFirestore.instance.collection("director_notifications").doc(notificationdetails.docs[0]["notification_id"]).update({
              "status" : "viewed"
            });
          }


        }else{
          var scheduleId = FirebaseService().generateUid();
          await FirebaseFirestore.instance.collection('schedules').doc(scheduleId).set({
            "staff_id": staffDetails["staff_id"],
            "schedule_id" : scheduleId,
            "day" : day,
            "time_from" : timeStarts,
            "time_to" : timeEnds
          });
        }

        Navigator.pop(context);
      }catch(e){
        print(e.toString());
      }


      setstate((){
        isLoading = false;
      });
    }
    */
  }, isLoading: isLoading)



          ],
        ),

      );
    });
  });
  setState((){});
}


@override
void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(length: 4, 
    child: Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFFFFF),
        elevation: 0,
        automaticallyImplyLeading: false,
        bottom: TabBar(
          indicatorColor: Constants().primaryBackground,
          labelStyle: TextStyle(fontWeight: FontWeight.bold,fontFamily: Constants().font,fontSize: 10.0),
          tabs: const [
          Tab(text:"About"),
          Tab(text:"Education"),
          Tab(text:"Experience"),
          Tab(text:"Schedule")
        ]),
      ),

      body:TabBarView(children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 20.0,vertical: 30.0),
         child: Column(
           children: [
             Row(
              mainAxisAlignment: MainAxisAlignment.center,
               children: [
                staffDetails.about == '' ?  MediumText(text: "Staff profile incomplete"):  Expanded(
                  child: MediumText(text: "${staffDetails.about}"),
                ),
               ],
             ),
           ],
         ),
        ),
        Container(
          height: double.maxFinite,
          padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 30.0),
          child:staffEducation.isEmpty ? ErrorPage(message:" No education history added") :  Column(
                   children: staffEducation.map((edulist){
                      return Container(
                      margin:const EdgeInsets.only(bottom:20.0),
                      child:  Row(
                            children: [
                              Expanded(
                                child: MediumText(text: "${edulist.institution} ${edulist.from} - ${edulist.to}"),
                              )
                            ],
                          ),
                    );
                   }).toList(),
                ),
        ),
        Container(
          height: double.maxFinite,
          padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 30.0),
          child: staffExperience.isEmpty ? ErrorPage(message: "Staff have not added work experience") : Column(
                  children: staffExperience.map((experience){
                      return Container(
                    margin:const EdgeInsets.only(bottom:20.0),
                    child: Row(
                            children: [
                              Expanded(
                                child: SmallText(text: "${experience.institution} ${experience.from} - ${experience.to} ${experience.position}"),
                              )
                            ],
                          ),
                  );
                  }).toList(),
                ),
        ),
        Container(
          height: double.maxFinite,
        padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 30.0),
          child: Column(
            children: [
            staffDetails.about == '' ? const SizedBox() : SizedBox(
              child: context.read<AuthBloc>().appUser.usertype != "Organization" ? const SizedBox() :  Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MediumText(text: "Add schedule"),
                  IconButton(onPressed: (){
                    addSchedule();
                  }, icon:Icon(Icons.calendar_month,color:Constants().primaryBackground))
                ],
              ),
            ),
              ThemeHelper().gap(context, 0.02),
              Container(
                height: double.maxFinite,
                child:staffSchedules.isEmpty ? ErrorPage(message: "no schedule added") : Column(
                   children: staffSchedules.map((schedule){
                    return GestureDetector(child: Container(
                      margin:const EdgeInsets.only(bottom:20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SmallText(text: "${schedule.day.toUpperCase()}  ${schedule.timeFrom.toUpperCase()} - ${schedule.timeTo.toUpperCase()}"),
                               context.read<AuthBloc>().appUser.usertype == "Organization" ? IconButton(onPressed: (){
                                setState(() {
                                  activeSchedule = schedule;
                                  activeScheduleIndex = staffSchedules.indexOf(schedule);
                                });
                              }, icon: const Icon(Icons.cancel,color:Colors.black)) : const SizedBox()
                            ],
                          ),
                    ));
                   }).toList(),
                ),
              )
            ],
          )
        )
      ])
    ));
  }
}