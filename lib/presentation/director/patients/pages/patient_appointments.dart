
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/data/models/patients.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/director/patients/blocs/director_patient_data_bloc.dart';
import 'package:degesh/presentation/director/patients/states/director_patient_data_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';


class PatientAppointments extends StatefulWidget {
  final Patients patient;
  const PatientAppointments({super.key,required this.patient});

  @override
  State<PatientAppointments> createState() => _PatientAppointmentsState(patient);
}

class _PatientAppointmentsState extends State<PatientAppointments> {
 Patients? patient;
  _PatientAppointmentsState(this.patient);
 

  @override
  void initState() {
    super.initState();
    context.read<DirectorPatientDataBloc>().getPatientAppointments(patient!.id,context.read<DirectorDashboardBloc>().organizationData.id);
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: MediumText(text: patient!.name.toUpperCase() + " Appointments"),
      ),
      body:BlocBuilder<DirectorPatientDataBloc,DirectorPatientDataStates>(
        builder: (context,state){
          if(state is GettingAppointments){
            return ThemeHelper().pageLoader();
          }else if(state is GetAppointmentsError){
            return ErrorPage(message: state.message);
          }else if(state is GetAppointmentsSuccess){
            if(state.appointments.isEmpty){
              return ErrorPage(message: "No Appointment Record");
            }else{
              return SafeArea(
        child: ListView(
          children: state.appointments.map((appointment){
            return GestureDetector(
                    onTap:(){
                    //  Navigator.push(context,MaterialPageRoute(builder:(context) => DisplayAppointmentDetails(appointment: appointment)));
                    },
                    child: Container(
                      decoration: ThemeHelper().containerDecoration(),
                      padding:ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                      margin:const EdgeInsets.only(bottom:20.0),
                      child: ListTile(
                        title: MediumText(text: "Date : ${appointment.date}"),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MediumText(text: "Time : ${appointment.time}"),
                            appointment.status == "pending" ? Row(
                              children: [
                                Text("Status:",style:GoogleFonts.nunitoSans(fontWeight:FontWeight.bold)), Text(' Pending',style:GoogleFonts.nunitoSans(fontWeight:FontWeight.bold,color:Colors.red))
                              ],
                            ) : Container(
                              child: appointment.status == "completed" ? Row(
                                children: [
                                Text("Status:",style:GoogleFonts.nunitoSans(fontWeight:FontWeight.bold)), Text(' Completed',style:GoogleFonts.nunitoSans(fontWeight:FontWeight.bold,color:Colors.green))
                              ]
                            ) : Row(
                                children: [
                                Text("Status:",style:GoogleFonts.nunitoSans(fontWeight:FontWeight.bold)), Text(' Active',style:GoogleFonts.nunitoSans(fontWeight:FontWeight.bold,color:Colors.orange))
                              ]
                            ),
                            )
                          ],
                        ),
                      ),
                    ),
                  );
          }).toList(),
        ),
      );
            }
          }else{
            return const SizedBox();
          }
        },
      ),
    );
  }
}