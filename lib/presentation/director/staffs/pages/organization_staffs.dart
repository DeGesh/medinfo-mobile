
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/director/dashboard/components/director_menu.dart';
import 'package:degesh/presentation/director/staffs/blocs/add_staff_bloc.dart';
import 'package:degesh/presentation/director/staffs/blocs/staff_bloc.dart';
import 'package:degesh/presentation/director/staffs/components/staff_card.dart';
import 'package:degesh/presentation/director/staffs/pages/add_organization_staff.dart';
import 'package:degesh/presentation/director/staffs/states/add_staff_states.dart';
import 'package:degesh/presentation/director/staffs/states/staff_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class OrganizationStaffs extends StatefulWidget {
  const OrganizationStaffs({super.key});

  @override
  State<OrganizationStaffs> createState() => _OrganizationStaffsState();
}

class _OrganizationStaffsState extends State<OrganizationStaffs> {
 Organization? organization;


 @override
 void initState() {
    super.initState();
   setState(() {
     organization = context.read<DirectorDashboardBloc>().organizationData;
   });

   context.read<StaffBloc>().getStaffs(organization!.id);
   
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(

        title: MediumText(text:organization!.name + ' staff list'),
        centerTitle: true,
      ),

      drawer:const DirectorMenu(hiddenRoute: "staffs"),
      body:SafeArea(
        child: BlocBuilder<StaffBloc,StaffStates>(builder: (context,state){
          if(state is GettingStaffs){
            return ThemeHelper().pageLoader();
          }else if(state is GetStaffError){
            return ErrorPage(message: state.message);
          }else if(state is GetStaffSuccess){
            return ListView(
          children: [
          
        
            Container(
              decoration:ThemeHelper().containerDecoration(),
              padding:ThemeHelper().widgetPadding(horizontal: 15, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // ignore: prefer_interpolation_to_compose_strings
                  MediumText(text: "Total Staffs ${state.staffs.length}"),
                  BlocConsumer<AddStaffBloc,AddStaffStates>(
                    builder:(context,state){
                      if(state is GettingServices){
                        return IconButton(onPressed:() async{
                  },icon:Image(image:AssetImage(AppImages.addIcon),width:30.0)
                  );
                      }else{
                        return IconButton(onPressed:() async{
                      context.read<AddStaffBloc>().getServices(organization!.id);
                  },icon:Image(image:AssetImage(AppImages.addIcon),width:30.0)
                  );
                      }
                    },
                    listener: (context,state){
                      if(state is GetServicesError){
                        ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                      }else if(state is GetServicesSuccess){
                        if(state.services.isEmpty){
                          ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("You need to add a list of services your render before you can add a staff"));
                        }else{
                          Navigator.push(context,MaterialPageRoute(builder: (context) => AddOrganizationStaff()));
                        }
                      }
                    })
                ],
              ),
            ),

            Container(
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              decoration: ThemeHelper().containerDecoration(),
              child: Row(
                children: [
                  Expanded(
                    child: SmallText(text: "Record of staffs engaged by ${organization!.name}"),
                  )
                ],
              ),
            ),
        
            ThemeHelper().gap(context,0.01),
            state.staffs.isEmpty ? Center(
              child: ErrorPage(message: "you have not added any staff"),
            ) : Column(
              children: state.staffs.map((staff){
                return OrganizationStaffCard(staff: staff,staffUser: context.read<StaffBloc>().users[state.staffs.indexOf(staff)]);
              }).toList(),
            ),

             ThemeHelper().gap(context, 0.1)
          ],

        );
          }else{
            return const SizedBox();
          }
        }),
      ),

     
    );
  }
}