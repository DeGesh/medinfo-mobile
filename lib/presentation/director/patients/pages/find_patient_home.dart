
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/director/patients/pages/find_patients.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FindPatientHome extends StatefulWidget {
  const FindPatientHome({super.key});

  @override
  State<FindPatientHome> createState() => _FindPatientHomeState();
}

class _FindPatientHomeState extends State<FindPatientHome> {


  @override
  initState(){
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
     
        title:const MediumText(text: "Find Users"),
        centerTitle: true,
      ),

      body:SafeArea(
        child: Column(
          children: [
            ThemeHelper().gap(context, 0.01),
            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MediumText(text: "Finding Users"),

                  Row(
                    children: [
                      Expanded(
                        child: SmallText(text: "Find users who are registered on the platform but do not have any booking history with ${context.read<DirectorDashboardBloc>().organizationData.name}, you can view their profiles, reach out to them an send them invites to view your services")
                        )
                    ],
                  ),
                  ThemeHelper().gap(context,0.01),

                   const Row(
                    children: [
                      Expanded(
                        child: SmallText(text: "Once they view your invite and are inpressed with your services and rating, they can accept to be one of your clients")
                        )
                    ],
                  ),

                  ThemeHelper().gap(context, 0.02),


                  SizedBox(
                    width:double.maxFinite,
                    child: BigButton(context, text: "Find Users", pressed: (){
                      Navigator.push(context,MaterialPageRoute(builder: (context) => const FindPatients()));
                    }, isLoading: false),
                  )
                ],
              ),
            )
          ],
        ),
      )
    );
  }
}