import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/temperature.dart';
import 'package:degesh/presentation/user/records/blocs/user_temperature_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_temperature_states.dart';
import 'package:degesh/presentation/user/records/pages/user_temperature.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class AddTemperature extends StatefulWidget {
  final AppUser user;
  const AddTemperature({super.key,required this.user});

  @override
  State<AddTemperature> createState() => _AddTemperatureState(user);
}

class _AddTemperatureState extends State<AddTemperature> {
   AppUser? user;
   _AddTemperatureState(this.user);
   final TextEditingController temperatureController = TextEditingController();
   GlobalKey<FormState> formkey = GlobalKey<FormState>();

   saveTemperature(){
    final userTemperatureBloc = context.read<UserTemperatureBloc>();
    if(!formkey.currentState!.validate()){
      return;
    }else{
      formkey.currentState!.save();
      Temperature temperature = Temperature(
        createdAt: DateTime.now().millisecondsSinceEpoch, 
        id: DateTime.now().millisecondsSinceEpoch.toString(), 
        userId: user!.uid, value: double.parse(temperatureController.text));
      userTemperatureBloc.addTemperature(temperature);
    }
   }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: MediumText(text: "Add a new temperature data"),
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
                       child: SmallText(text: "Please add the new temperature data below, note that you will always be notified every seven(7) days from your last update to add your latest temperature data"),
                     )
                   ],
                 ),

                 ThemeHelper().gap(context, 0.02),

                 Row(
                   children: [
                     MediumText(text:"Current temperature(c)"),
                   ],
                 ),

                 const SizedBox(height:5.0),
                 TextFormField(
                  controller:temperatureController,
                  keyboardType:TextInputType.number,
                  style:inputStyle(),
                  validator:(value){
                    if(value!.isEmpty){
                      return "please enter your latest temperature";
                    }
                    return null;
                  }

                 ),

                 ThemeHelper().gap(context, 0.02),
                 SizedBox(width:double.maxFinite,
                 child: BlocConsumer<UserTemperatureBloc,UserTemperatureStates>(
                  builder:(context,state){
                    if(state is AddingTemperature){
                      return BigButton(context, text: "Save", pressed: (){}, isLoading:true);
                    }else{
                      return BigButton(context, text: "Save", pressed: (){
                        saveTemperature();
                      }, isLoading:false);
                    }
                  }, 
                  listener:(context,state){
                    if(state is AddingTemperatureError){
                      ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                    }
                    if(state is AddingTemperatureSuccess){
                      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => UserTemperature()),(route) => false);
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