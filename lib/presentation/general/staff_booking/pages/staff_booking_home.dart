
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/presentation/general/staff_booking/blocs/staff_user_booking_bloc.dart';
import 'package:degesh/presentation/general/staff_booking/pages/staff_process_booking.dart';
import 'package:degesh/presentation/general/staff_booking/states/staff_user_booking_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StaffBookingHome extends StatefulWidget {
  const StaffBookingHome({super.key});

  @override
  State<StaffBookingHome> createState() => _StaffBookingHomeState();
}

class _StaffBookingHomeState extends State<StaffBookingHome> {
 final TextEditingController phoneController = TextEditingController();
final GlobalKey<FormState> formkey = GlobalKey<FormState>();

verifyPhoneNumber(){
  if(!formkey.currentState!.validate()){
    return;
  }else{
    formkey.currentState!.save();
    context.read<StaffUserBookingBloc>().verifyPhoneNumber(phoneController.text);
  }
}
 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:MediumText(text: "Booking"),
        centerTitle: true,
      ),

      body:ListView(
        children: [
          ThemeHelper().gap(context, 0.005),
          Container(
            decoration: ThemeHelper().containerDecoration(),
            padding:ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
            child: Form(
              key:formkey,
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: SmallText(text: "To book for a user, please enter the user phone number to proceed"))
                    ],
                  ),
                  const SizedBox(height:10.0),
              
                  Row(
                    children: [
                      MediumText(text: "User's Phone Number :")
                    ],
                  ),
                  const SizedBox(height: 5.0),
                  TextFormField(controller: phoneController,keyboardType:TextInputType.phone,
                  style:inputStyle(),
                  decoration:InputDecoration(
                    hintText: "e.g +448078907656"
                  ),
                  validator: (value){
                    if(value!.isEmpty){
                      return "Enter phone number";
                    }
                  },
                  ),

                  ThemeHelper().gap(context, 0.02),

                  SizedBox(
                    width:double.maxFinite,
                    child: BlocConsumer<StaffUserBookingBloc,StaffUserBookingStates>(
                      builder: (context,state){
                        if(state is VerifyingPhoneNumber){
                          return BigButton(context, text: "Verify", pressed: (){
                          }, isLoading: true);
                        }else{
                          return BigButton(context, text: "Verify", pressed: (){
                            verifyPhoneNumber();
                          }, isLoading: false);
                        }
                      },

                      listener: (context,state){
                        if(state is VerifyPhoneNumberError){
                          ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                        }else if(state is VerifyPhoneNumberSuccess){
                          Navigator.push(context,MaterialPageRoute(builder: (context) => StaffProcessBooking(user: state.user)));
                        }
                      },
                    ),
                  ),
                  
                  ThemeHelper().gap(context, 0.03)
                
              
                ],
              ),
            ),
          )
        ],
      )
    );
  }
}