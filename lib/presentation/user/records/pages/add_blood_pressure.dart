import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/blood_pressure.dart';
import 'package:degesh/presentation/user/records/blocs/user_blood_pressure_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_blood_pressure_states.dart';
import 'package:degesh/presentation/user/records/pages/user_bloood_pressure.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class AddBloodPressure extends StatefulWidget {
  final AppUser user;
  const AddBloodPressure({super.key,required this.user});

  @override
  State<AddBloodPressure> createState() => _AddBloodPressureState(user);
}

class _AddBloodPressureState extends State<AddBloodPressure> {
   AppUser? user;
   _AddBloodPressureState(this.user);
   final TextEditingController pressureController = TextEditingController();
   GlobalKey<FormState> formkey = GlobalKey<FormState>();

   saveBloodPressure(){
    final userBloodPressureBloc = context.read<UserBloodPressureBloc>();
    if(!formkey.currentState!.validate()){
      return;
    }else{
      formkey.currentState!.save();
      BloodPressure bloodPressure = BloodPressure(
        createdAt: DateTime.now().millisecondsSinceEpoch, 
        id: DateTime.now().millisecondsSinceEpoch.toString(), 
        userId: user!.uid, value: double.parse(pressureController.text));
      userBloodPressureBloc.addBloodPressure(bloodPressure);
    }
   }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: MediumText(text: "Add a new Blood Pressure data"),
      ),

      body:SafeArea(child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.02,vertical: 10.0),
          child: Form(
           key:formkey,
           child: Container(
             decoration: ThemeHelper().containerDecoration2(),
             padding: ThemeHelper().widgetPadding(horizontal: 10.0, vertical: 10.0),
             child: Column(
               children: [
                 Row(
                   children: [
                     Expanded(
                       child: SmallText(text: "Please add the new Blood Pressure data below, note that you will always be notified every seven(7) days from your last update to add your latest weight data"),
                     )
                   ],
                 ),

                 ThemeHelper().gap(context, 0.02),

                 Row(
                   children: [
                     MediumText(text:"Current Systolic Blood Pressure (mm Hg)"),
                   ],
                 ),

                 const SizedBox(height:5.0),
                 TextFormField(
                  controller:pressureController,
                  keyboardType:TextInputType.number,
                  style:inputStyle(),
                  validator:(value){
                    if(value!.isEmpty){
                      return "please enter your latest weight";
                    }
                    return null;
                  }

                 ),

                 ThemeHelper().gap(context, 0.02),
                 SizedBox(width:double.maxFinite,
                 child: BlocConsumer<UserBloodPressureBloc,UserBloodPressureStates>(
                  builder:(context,state){
                    if(state is AddingBloodPressure){
                      return BigButton(context, text: "Save", pressed: (){}, isLoading:true);
                    }else{
                      return BigButton(context, text: "Save", pressed: (){
                        saveBloodPressure();
                      }, isLoading:false);
                    }
                  }, 
                  listener:(context,state){
                    if(state is AddingBloodPressureError){
                      ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                    }
                    if(state is AddingBloodPressureSuccess){
                      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => UserBloodPressure()),(route) => false);
                    }
                  }),
                 ),

                 ThemeHelper().gap(context, 0.02)

               ],
             ),
           ),
          ),
        ),
      ))
    );
  }
}