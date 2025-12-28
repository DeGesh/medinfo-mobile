
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/user_circular_image.dart';
import 'package:degesh/common/widgets/user_mediumname.dart';
import 'package:degesh/data/models/booking.dart';
import 'package:degesh/data/models/patients.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/director/bookings/pages/organization_booked_details.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/director/patients/blocs/director_patient_data_bloc.dart';
import 'package:degesh/presentation/director/patients/states/director_patient_data_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';


class PatientBookings extends StatefulWidget {
  final Patients patient;
  const PatientBookings({super.key,required this.patient});

  @override
  State<PatientBookings> createState() => _PatientBookingsState(patient);
}

class _PatientBookingsState extends State<PatientBookings> {
Patients? patient;
 _PatientBookingsState(this.patient);
 @override
 initState(){
  super.initState();
  context.read<DirectorPatientDataBloc>().getPatientBookings(patient!.id,context.read<DirectorDashboardBloc>().organizationData.id);

 }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
     
        title: Row(
          children: [
            UserMediumName(id: patient!.userId), const MediumText(text: " Bookings")
          ],
        ),
      ),

      body:BlocBuilder<DirectorPatientDataBloc,DirectorPatientDataStates>(
        builder:(context,state){
          if(state is GettingBookings){
            return ThemeHelper().pageLoader();
          }else if(state is GetBookingsError){
            return ErrorPage(message: state.message);
          }else if(state is GetBookingsSuccess){
            if(state.bookings.isEmpty){
              return ErrorPage(message: "No Booking records");
            }else{
              return SingleChildScrollView(
              physics: const ScrollPhysics(),
              child: ListView.builder(
                shrinkWrap:true,
                itemCount: state.bookings.length,
                itemBuilder:(context,index){
                  final Booking booking = state.bookings[index];
                  if(context.read<AuthBloc>().appUser.usertype == "Personal User"){
                    return GestureDetector(
                      child: Container(
                        decoration: ThemeHelper().containerDecoration(),
                        padding:ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                        child: ListTile(
                        
                        ),
                      ),
                    );
                  }else if(context.read<AuthBloc>().appUser.usertype == "Organization" || context.read<AuthBloc>().appUser.usertype == "Cordinator"){
                    return GestureDetector(
                            onTap:(){
                            Navigator.push(context,MaterialPageRoute(builder:(context) => OrganizationBookedDetails(booking: booking)));
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 10.0),
                              decoration:ThemeHelper().containerDecoration(),
                              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                              child: ListTile(
                                leading: SizedBox(
                                  width:MediaQuery.of(context).size.width * 0.15,
                                  child:booking.staffId == "" ? CircleAvatar(child: Icon(Icons.person,size:30)) : UserCircularImage(id: booking.staffId)
                                ),
                                title:booking.staffId == "" ? MediumText(text: "no staff assigned") : UserMediumName(id: booking.staffId),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        SmallText(text: booking.specialization)
                                      ],
                                    ),

                                     
                                      MediumText(text: "Date : ${booking.date}") ,
                                    booking.status == "pending" ? Row(
                                      children: [
                                        const SmallText(text: "status"),
                                        const SizedBox(width:10.0),
                                        Text("Pending",style:GoogleFonts.nunitoSans(color:Colors.red,fontWeight:FontWeight.bold))
                                      ],
                                    ) : Row(
                                      children: [
                                               SmallText(text: "status"),
                                        const SizedBox(width:10.0),
                                        Text(booking.status,style:GoogleFonts.nunitoSans(color:Colors.green,fontWeight:FontWeight.bold))
                                      ],
                                    )
                                  ],
                                ),
                                //trailing: booking["created"] == null ? MediumText(text: DateTime.now().toString()) : MediumText(text: DateTime.fromMillisecondsSinceEpoch(booking["created"] * 1000).toString()),
                              ),
                            ),
                          );
                  }else{
                    return Container(
                      
                    );
                  }
                }
              ),
            );
            }
          }else{
            return const SizedBox();
          }
        })
    );
  }
}