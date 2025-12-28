import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/bigtext.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/light_text.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/presentation/director/staffs/blocs/director_staff_details_bloc.dart';
import 'package:degesh/presentation/director/staffs/blocs/staff_bloc.dart';
import 'package:degesh/presentation/director/staffs/components/staff_tab_bar.dart';
import 'package:degesh/presentation/director/staffs/pages/complete_organization_staff.dart';
import 'package:degesh/presentation/director/staffs/states/director_staff_details_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrganizationStaff extends StatefulWidget {
  final Staff staffDetails;
  const OrganizationStaff({super.key,required this.staffDetails});

  @override
  State<OrganizationStaff> createState() => _OrganizationStaffState(staffDetails);
}

class _OrganizationStaffState extends State<OrganizationStaff> {
  Staff? staffDetails;
  _OrganizationStaffState(this.staffDetails);


 getStaffDetails() async{
   final staffBloc = context.read<DirectorStaffDetailsBloc>();
   staffBloc.getStaffUserDetails(staffDetails!.id);
 }

 @override
 void initState() {
    super.initState();
    getStaffDetails();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      appBar:AppBar(
       iconTheme: const IconThemeData(color:Color(0xFFFFFFFF)),
       backgroundColor: Constants().primaryBackground,
       title:  BlocBuilder<DirectorStaffDetailsBloc,DirectorStaffDetailsStates>(builder: (context,state){
        if(state is GetStaffUserDetailsSuccess){
          return LightText(text: state.staffUserDetails.name);
        }else{
          return const SizedBox();
        }
       }),
      centerTitle: true,
      ),

      body:BlocBuilder<DirectorStaffDetailsBloc,DirectorStaffDetailsStates>(builder: (context,state){
        if(state is GettingStaffUserDetails){
          return ThemeHelper().pageLoader();
        }else if(state is GetStaffUserDetailsError){
          return ErrorPage(message: state.message);
        }else if(state is GetStaffUserDetailsSuccess){
          return SafeArea(
        child: Container(
          //padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
          child: ListView(
            children: [
           state.staffUserDetails.image == 'no image' ?  ThemeHelper().gap(context,0.01) : const SizedBox(),
              state.staffUserDetails.image != 'no image' ? Center(
                child: CachedNetworkImage(
                  imageUrl: state.staffUserDetails.image,
                  imageBuilder: (context,staffImage){
                    return  Container(
                  width:double.maxFinite,
                  height: MediaQuery.of(context).size.height * 0.3,
                  decoration: BoxDecoration(
                   
                    image:DecorationImage(image:staffImage,fit:BoxFit.cover)
                  ),
                );
                  },
                  ),
              ) : Container(
                child: Icon(Icons.person,color:Colors.grey,size:200),
              ),
                  ThemeHelper().gap(context,0.03),
                Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                   
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                        BigText(text: "${state.staffUserDetails.title} ${state.staffUserDetails.name}"),
                         state.staffUserDetails.gender == "" ? IconButton(onPressed: (){
                          Navigator.push(context,MaterialPageRoute(builder:(context) => CompleteOrganizationStaff(uid: state.staffUserDetails.uid)));
                         }, icon: Icon(Icons.edit,color:Constants().primaryBackground)) : const SizedBox()
                        ],
                      ),
                      MediumText(text: staffDetails!.specialization),
                      MediumText(text: "${state.staffUserDetails.position}"),
                      SmallText(text: staffDetails!.level)
                    ],
                  ),

                  const Divider(height:20.0),


                  Container(
                    padding: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.04,right: MediaQuery.of(context).size.width * 0.04,top:20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            CircleAvatar(
                              child: Icon(Icons.book_online,color:Constants().primaryBackground),
                            ),
                            const SizedBox(height:5.0),
                              const SmallText(text: "bookings"),
                               const SizedBox(height:5.0),
                              MediumText(text: state.totalBookings.toString())
                          ],
                        ),
                        Column(
                           children: [
                            CircleAvatar(
                              child: Icon(Icons.person,color:Constants().primaryBackground),
                            ),
                             const SizedBox(height:5.0),
                              const SmallText(text: "patients"),
                               const SizedBox(height:5.0),
                              MediumText(text: "${state.totalPatients}")
                          ]
                        ),
                        Column(
                           children: [
                            CircleAvatar(
                              child: Icon(Icons.visibility,color:Constants().primaryBackground),
                            ),
                             const SizedBox(height:5.0),
                              const SmallText(text: "reviews"),
                               const SizedBox(height:5.0),
                              MediumText(text: "${staffDetails!.reviews}")
                          ]
                        ),
                        Column(
                           children: [
                            const CircleAvatar(
                              child: Icon(Icons.star,color:Colors.orange),
                            ),
                             const SizedBox(height:5.0),
                              const SmallText(text: "rating"),
                               const SizedBox(height:5.0),
                              MediumText(text: "${staffDetails!.rating}")
                          ]
                        )
                      ],
                    ),
                  ),

                 

                  SizedBox(
                    height:MediaQuery.of(context).size.height,
                    width:MediaQuery.of(context).size.width,
                    child: StaffTabbar(staffDetails: staffDetails!,staffEducation: state.staffEducation,staffExperience: state.staffWorkExperience,staffSchedules:state.staffSchedules))
            ],
          ),
        ),
      );
        }else{
          return const SizedBox();
        }
      })
    );
  }
}