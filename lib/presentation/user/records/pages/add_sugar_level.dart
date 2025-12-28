import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/sugar_level.dart';
import 'package:degesh/data/models/weight.dart';
import 'package:degesh/presentation/user/records/blocs/user_sugar_level_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_sugar_level_states.dart';
import 'package:degesh/presentation/user/records/blocs/user_weight_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_weight_states.dart';
import 'package:degesh/presentation/user/records/pages/user_sugar_level.dart';
import 'package:degesh/presentation/user/records/pages/user_weight.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class AddSugarLevel extends StatefulWidget {
  final AppUser user;
  const AddSugarLevel({super.key,required this.user});

  @override
  State<AddSugarLevel> createState() => _AddSugarLevelState(user);
}

class _AddSugarLevelState extends State<AddSugarLevel> {
   AppUser? user;
   _AddSugarLevelState(this.user);
   final TextEditingController sugarController = TextEditingController();
   GlobalKey<FormState> formkey = GlobalKey<FormState>();

   saveSugarLevel(){
    final userSugarLevelBloc = context.read<UserSugarLevelBloc>();
    if(!formkey.currentState!.validate()){
      return;
    }else{
      formkey.currentState!.save();
      SugarLevel sugarLeevl = SugarLevel(
        createdAt: DateTime.now().millisecondsSinceEpoch, 
        id: DateTime.now().millisecondsSinceEpoch.toString(), 
        userId: user!.uid, value: double.parse(sugarController.text));
      userSugarLevelBloc.addNewSugarLevel(sugarLeevl);
    }
   }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: MediumText(text: "Add a new Sugar Level data"),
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
                       child: SmallText(text: "Please add the new sugar level data below, note that you will always be notified every seven(7) days from your last update to add your latest weight data"),
                     )
                   ],
                 ),

                 ThemeHelper().gap(context, 0.02),

                 Row(
                   children: [
                     MediumText(text:"Current Sugar Level(mm/dL)"),
                   ],
                 ),

                 const SizedBox(height:5.0),
                 TextFormField(
                  controller:sugarController,
                  keyboardType:TextInputType.number,
                  style:inputStyle(),
                  validator:(value){
                    if(value!.isEmpty){
                      return "please enter your latest sugar level";
                    }
                    return null;
                  }

                 ),

                 ThemeHelper().gap(context, 0.02),
                 SizedBox(width:double.maxFinite,
                 child: BlocConsumer<UserSugarLevelBloc,UserSugarLevelStates>(
                  builder:(context,state){
                    if(state is AddingUserSugarLevel){
                      return BigButton(context, text: "Save", pressed: (){}, isLoading:true);
                    }else{
                      return BigButton(context, text: "Save", pressed: (){
                        saveSugarLevel();
                      }, isLoading:false);
                    }
                  }, 
                  listener:(context,state){
                    if(state is AddingUserSugarLevelError){
                      ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                    }
                    if(state is AddingUserSugarLevelSuccess){
                      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => UserSugarLevel()),(route) => false);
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