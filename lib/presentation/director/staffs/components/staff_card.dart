import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/director/chats/staffchat/pages/staff_chat.dart';
import 'package:degesh/presentation/director/staffs/components/staff_mini_display.dart';
import 'package:degesh/presentation/director/staffs/pages/organization_staff.dart';
import 'package:degesh/presentation/director/staffs/pages/staff_bookings.dart';
import 'package:degesh/presentation/director/staffs/pages/staff_payments.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class OrganizationStaffCard extends StatefulWidget {
  final AppUser staffUser;
  final Staff staff;
  const OrganizationStaffCard({super.key,required this.staff,required this.staffUser});

  @override
  State<OrganizationStaffCard> createState() => _OrganizationStaffCardState(staff,staffUser);
}

class _OrganizationStaffCardState extends State<OrganizationStaffCard> {
  Staff? staff;
  AppUser? staffUser;
  _OrganizationStaffCardState(this.staff,this.staffUser);
  AppUser? user;

  @override
  void initState() {
    super.initState();
    setState(() {
      user = context.read<AuthBloc>().appUser;
    });
  
  }




  @override
  Widget build(BuildContext context) {
    return  Container(
                  margin:const EdgeInsets.symmetric(
                    vertical: 5.0
                  ),
                  padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                  width:double.maxFinite,
                  decoration:ThemeHelper().containerDecoration(),
                
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                     StaffMiniDisplay(staff:staffUser!),
                     const SizedBox(height:10.0),
                     Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MediumText(text: staff!.level)
                      ],
                     ),
            
                     const SizedBox(height:20.0),
                     Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children:[
                        Column(
                          children: [
                             user!.usertype == "Cordinator" ? IconButton(onPressed:() async{
                              /*
                              var chatDetails = await FirebaseFirestore.instance.collection("cordinator_chat").where("cordinator_id",isEqualTo: provider.userId).where("user_id",isEqualTo: staff["staff_id"]).where("chat_type",isEqualTo: "staff").get();
                               var user = await FirebaseFirestore.instance.collection("users").doc(staff["staff_id"]).get();
                              if(chatDetails.size > 0){
                                var chat = chatDetails.docs[0];
                                  Navigator.push(context,MaterialPageRoute(builder:(context) => CordinatorUserChat(user: user,chat:chat,chatId:chat["chat_id"],chatType: "staff")));
                              }else{
                                 Navigator.push(context,MaterialPageRoute(builder:(context) => CordinatorUserChat(user: user,chatType: "staff")));
                              }*/
                            },icon:Image(image:AssetImage(AppImages.chatIcon),width:20.0)
                            ) 
                            : IconButton(onPressed:(){
                            Navigator.push(context,MaterialPageRoute(builder:(context) => StaffChat(staffId: staff!.id)));
                            },icon:Image(image:AssetImage(AppImages.chatIcon),width:20.0)),
                            const SmallText(text: "Staff Chat")
                          ],
                        ),
                         Column(
                          children: [
                            IconButton(onPressed:(){
                              Navigator.push(context,MaterialPageRoute(builder:(context) => OrganizationStaff(staffDetails: staff!)));
                            },icon:Icon(Icons.visibility,color:Constants().primaryBackground)),
                            const SmallText(text: "View")
                          ],
                         ),
            
                          Column(
                          children: [
                            IconButton(onPressed:(){
                            Navigator.push(context, MaterialPageRoute(builder:(context) => StaffBookings(staffId:  staff!.id)));
                            },icon:Icon(Icons.calendar_month,color:Constants().primaryBackground)),
                            const SmallText(text: "Bookings")
                          ],
                         ),
            
            
                          Column(
                          children: [
                            IconButton(onPressed:(){
                               Navigator.push(context, MaterialPageRoute(builder:(context) => StaffPayments(staffId:  staff!.id)));
                            },icon:Icon(Icons.money,color:Constants().primaryBackground)),
                            const SmallText(text: "Payments")
                          ],
                         )
                      ]
                     ),
                     const SizedBox(height:10.0),
                     Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                      
                          children: [
                            const SmallText(text: "Profile"),
                  SizedBox(
                    width:MediaQuery.of(context).size.width * 0.3,
                    child: LinearPercentIndicator(
                      animation: true,
                      animationDuration: 1000,
                      lineHeight: 15.0,
                      percent:staff!.about == "" ? 0.5 : 1.0,
                      progressColor: staff!.about  == "" ? Colors.red : Colors.green,
                      backgroundColor: staff!.about == '' ? Colors.red.shade100 : Colors.green.shade100,
                      ),
                  )
                          ],
                        ),
                        Row(
                          children: [
                            const SmallText(text: "status"),
                            const SizedBox(width:10.0),
                            staff!.status == "pending" ? Text("Pending",style:TextStyle(color:Colors.red,fontFamily: Constants().font,fontWeight: FontWeight.bold,fontSize: 10.0)) : Text(staff!.status,style:TextStyle(color:Colors.green,fontFamily: Constants().font,fontWeight:FontWeight.bold,fontSize: 10.0))
                          ],
                        )
                      
                      ],
                     )
                    ],
                  )
                );
    
    
    
    
    
    
    
   
  }
}