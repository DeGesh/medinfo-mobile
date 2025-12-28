import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/booking_appointment.dart';
import 'package:degesh/presentation/user/booking/pages/display_appointment_details.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppointmentCard extends StatelessWidget {
  final BookingAppointment appointment;
  final AppUser staff;
  const AppointmentCard({super.key,required this.appointment,required this.staff});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
                    onTap:(){
                      Navigator.push(context,MaterialPageRoute(builder:(context) => DisplayAppointmentDetails(appointment: appointment)));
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
  }
}