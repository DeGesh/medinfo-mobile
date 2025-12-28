import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/weight.dart';
import 'package:degesh/presentation/user/records/blocs/user_weight_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_weight_states.dart';
import 'package:degesh/presentation/user/records/pages/user_weight.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class AddWeight extends StatefulWidget {
  final AppUser user;
  const AddWeight({super.key,required this.user});

  @override
  State<AddWeight> createState() => _AddWeightState(user);
}

class _AddWeightState extends State<AddWeight> {
   AppUser? user;
   _AddWeightState(this.user);
   final TextEditingController weightController = TextEditingController();
   GlobalKey<FormState> formkey = GlobalKey<FormState>();

   saveWeight(){
    final userWeightBloc = context.read<UserWeightBloc>();
    if(!formkey.currentState!.validate()){
      return;
    }else{
      formkey.currentState!.save();
      Weight weight = Weight(
        createdAt: DateTime.now().millisecondsSinceEpoch, 
        id: DateTime.now().millisecondsSinceEpoch.toString(), 
        userId: user!.uid, value: double.parse(weightController.text));
      userWeightBloc.savingWeight(weight);
    }
   }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: MediumText(text: "Add a new weight data"),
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
                       child: SmallText(text: "Please add the new weight data below, note that you will always be notified every seven(7) days from your last update to add your latest weight data"),
                     )
                   ],
                 ),

                 ThemeHelper().gap(context, 0.02),

                 Row(
                   children: [
                     MediumText(text:"Current Weight(Kg)"),
                   ],
                 ),

                 const SizedBox(height:5.0),
                 TextFormField(
                  controller:weightController,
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
                 child: BlocConsumer<UserWeightBloc,UserWeightStates>(
                  builder:(context,state){
                    if(state is AddingWeight){
                      return BigButton(context, text: "Save", pressed: (){}, isLoading:true);
                    }else{
                      return BigButton(context, text: "Save", pressed: (){
                        saveWeight();
                      }, isLoading:false);
                    }
                  }, 
                  listener:(context,state){
                    if(state is AddingWeightError){
                      ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                    }
                    if(state is AddingWeightSuccess){
                      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => UserWeight()),(route) => false);
                    }
                  }),
                 ),

                 ThemeHelper().gap(context, 0.02)

               ],
             ),
           ),
          ),
        ),
      )
      )
    );
  }
}