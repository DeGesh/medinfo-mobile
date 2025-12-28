
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/success_display.dart';
import 'package:degesh/presentation/user/booking/pages/user_bookings.dart';
import 'package:degesh/presentation/user/dashboard/pages/dashboard.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BookingCompletion extends StatefulWidget {
  const BookingCompletion({super.key});

  @override
  State<BookingCompletion> createState() => _BookingCompletionState();
}

class _BookingCompletionState extends State<BookingCompletion> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
             padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.05),
          child: Column(
            children: [
              ThemeHelper().gap(context,0.2),
              Center(
                child: CircleAvatar(
                  backgroundColor: Colors.green,
                  radius: 30,
                  child: Icon(Icons.check,size:25,color:Colors.white),
                ),
              ),

               const SizedBox(height: 20.0),

              Text("Your booking details has been submitted successfully, you will be contacted very soon",style:GoogleFonts.nunitoSans(fontSize:12.0,fontWeight:FontWeight.w800),textAlign: TextAlign.center),
           
               const SizedBox(height: 20.0),
              SizedBox(
                width:double.maxFinite,
                child: BigButton(context, text: 'Back', pressed: (){
                  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => UserDashboard(selectedIndex: 1)), (route) => false);
                }, isLoading: false),
              )
            ],
          ),
        ),
      ),
    );
  }
}