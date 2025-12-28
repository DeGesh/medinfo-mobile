
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/user_circular_image.dart';
import 'package:degesh/common/widgets/user_mediumname.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/staffUserChat.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/director/chats/userchat/blocs/staff_chats_bloc.dart';
import 'package:degesh/presentation/director/chats/userchat/pages/staff_personal_chat.dart';
import 'package:degesh/presentation/director/chats/userchat/states/staff_chats_states.dart';
import 'package:degesh/presentation/director/dashboard/components/director_menu.dart';
import 'package:degesh/presentation/user/dashboard/components/user_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class StaffUserChats extends StatefulWidget {
  const StaffUserChats({super.key});

  @override
  State<StaffUserChats> createState() => _StaffUserChatsState();
}

class _StaffUserChatsState extends State<StaffUserChats> {
  AppUser? user;
 

  @override
  void initState() {
    super.initState();
    setState(() {
      user = context.read<AuthBloc>().appUser;
    });
    final staffChatsBloc = context.read<StaffChatsBloc>();
    staffChatsBloc.getStaffChats(user!.uid);

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
     
        title: const MediumText(text: "My chats"),
      ),

      drawer:user!.usertype == "Organization" ? const DirectorMenu(hiddenRoute: "chats")  : const SizedBox(),

      body:BlocBuilder<StaffChatsBloc,StaffChatsStates>(builder: (context,state){
        if(state is GettingStaffChats){
          return ThemeHelper().pageLoader();
        }else if(state is GetStaffChatsError){
          return ErrorPage(message: state.message);
        }else if(state is GetStaffChatsSuccess){
          if(state.chats.isEmpty){
            return ErrorPage(message: "No chat history");
          }else{
           return ListView.builder(
                itemCount:state.chats.length,
                itemBuilder: (context,index){
                  final StaffUserChat chat  = state.chats[index];
                  return GestureDetector(
                    onTap:(){
                      Map chatUser = {
                        "user_id" : chat.user,
                      };

                      Navigator.push(context,MaterialPageRoute(builder:(context) => StaffPersonalChat(chatUser:chatUser)));
                    },
                    child: Container(
                     margin:const EdgeInsets.only(top:2.5,bottom:2.5),
                      decoration:ThemeHelper().containerDecoration(),
                      padding:ThemeHelper().widgetPadding(horizontal: 10.0, vertical: 10.0),
                      child: ListTile(
                        leading: SizedBox(
                          width:MediaQuery.of(context).size.width * 0.15,
                          child:UserCircularImage(id: chat.staff),
                        ),
                    
                        title:UserMediumName(id:chat.staff),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(child: SmallText(text: chat.lastMessage))
                              ],
                            ),
                            MediumText(text: ThemeHelper().convertDate(chat.date))
                          ],
                        ),

                        trailing:chat.unreadMessages == 0 ? const SizedBox() : Container(
                          padding: EdgeInsets.all(10.0),
                          decoration: BoxDecoration(
                            color:Constants().primaryBackground,
                            shape:BoxShape.circle
                          ),
                          child: Text("${chat.unreadMessages}",style: GoogleFonts.nunitoSans(color:Colors.white,fontWeight: FontWeight.bold),),
                        ),
                      
                      ),
                    ),
                  );
                }
              );
          }
        }else{
          return const SizedBox();
        }
      }),

   
    );
  }
}