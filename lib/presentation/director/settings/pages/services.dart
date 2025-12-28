
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/director/dashboard/components/director_menu.dart';
import 'package:degesh/presentation/director/settings/components/display_services.dart';
import 'package:degesh/presentation/director/settings/pages/add_service.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OrganizationServices extends StatefulWidget {
  const OrganizationServices({super.key});

  @override
  State<OrganizationServices> createState() => _OrganizationServicesState();
}

class _OrganizationServicesState extends State<OrganizationServices> {
  Organization? organization;

  @override
  void initState() {
    super.initState();
    organization = context.read<DirectorDashboardBloc>().organizationData;
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
   
      appBar: AppBar(
     
        title: MediumText(text: organization!.name + " Services"),
        centerTitle: true,
      ),

      drawer: const DirectorMenu(hiddenRoute: "services"),

      body:SafeArea(
        child: Container(
         // padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.02),
          child: ListView(
            children: [
              ThemeHelper().gap(context, 0.004),
              Container(
                //margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.02),
                decoration: ThemeHelper().containerDecoration(),
                padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        StreamBuilder(
                          stream:FirebaseFirestore.instance.collection("services").where("organization_id",isEqualTo:organization!.id).snapshots(),
                          builder:(context,AsyncSnapshot<QuerySnapshot>serviceStreams){
                            if(serviceStreams.hasData){
                              return MediumText(text: 'Total Services ${serviceStreams.data!.docs.length}');
                            }else{
                              return const SizedBox();
                            }
                          }
                        ),
                       GestureDetector(
                        onTap:(){
                          Navigator.push(context,MaterialPageRoute(builder:(context) => const AddOrganizationService()));
                        },
                        child:Container(
                          padding:const EdgeInsets.all(6.0),
                          decoration:BoxDecoration(
                            color:const Color(0xFFFFFFFF),
                            borderRadius:BorderRadius.circular(8.0),
                            boxShadow: const [
                              BoxShadow(blurRadius: 4,color:Colors.grey,offset:Offset(0,2)),
                              BoxShadow(blurRadius: 4,color:Colors.grey,offset:Offset(2,0))
                            ]
                          ),
                          child: Row(
                            children: [
                             const MediumText(text: "Add Service"),
                             const SizedBox(width:5.0),
                              Image(image:AssetImage(AppImages.addIcon),width:15.0)
                            ],
                          ),
                        )
                       )
                      ],
                    ),

                    ThemeHelper().gap(context,0.02),

                    Row(
                      children: [
                        Expanded(child: SmallText(text: "This is the list of services offered by ${organization!.name}"))
                      ],
                    )
                  ],
                ),
              ),

              DisplayServices(organizationId: organization!.id)
            ],
          ),
        ),
      )
    );
  }
}