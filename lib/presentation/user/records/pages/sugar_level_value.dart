import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/sugar_level.dart';
import 'package:degesh/data/models/weight.dart';
import 'package:degesh/presentation/user/records/blocs/delete_sugar_level_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/delete_sugar_level_states.dart';
import 'package:degesh/presentation/user/records/blocs/delete_weight_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/delete_weight_states.dart';
import 'package:degesh/presentation/user/records/blocs/user_sugar_level_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_sugar_level_states.dart';
import 'package:degesh/presentation/user/records/blocs/user_weight_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_weight_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';


class SugarLevelValues extends StatefulWidget {
  const SugarLevelValues({super.key});

  @override
  State<SugarLevelValues> createState() => _SugarLevelValuesState();
}

class _SugarLevelValuesState extends State<SugarLevelValues> {
  _SugarLevelValuesState();
  SugarLevel? activeSugarLevel;
  int? activeSugarLevelIndex;

  
confirmDelete() async{
await showDialog(context: context, 
  builder: (BuildContext context){
   return StatefulBuilder(builder: (BuildContext context,setstate){
      return AlertDialog(
      title: MediumText(text:"Confirm Delete"),
      content:Text("Are you sure you want to delete this sugar level test"),
      actions: [
      BlocConsumer<DeleteSugarLevelBloc,DeleteSugarLevelStates>(
        builder: (context,state){
          if(state is DeletingSugarLevel){
            return  TextButton(onPressed: () async{}, child:Text("Deleting...",style:GoogleFonts.nunitoSans(color:Colors.red,fontSize:12.0,fontWeight:FontWeight.w500)));
          }else{
            return  TextButton(onPressed: () async{
              final deleteSugarLevelBloc = context.read<DeleteSugarLevelBloc>();
              deleteSugarLevelBloc.deleteSugarLevel(activeSugarLevel!, activeSugarLevelIndex!);
            }, child:Text("Delete",style:GoogleFonts.nunitoSans(color:Colors.red,fontWeight:FontWeight.w500,fontSize:13.0)));
          }
        }, 
        listener: (context,state) async{
          if(state is DeleteSugarLevelError){
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
          }else if(state is DeleteSugarLevelSuccess){
           final userSugarLevelBloc = context.read<UserSugarLevelBloc>();
          await userSugarLevelBloc.removeSugarLevel(state.sugarLevelIndex);
            setstate((){
              activeSugarLevel = null;
              activeSugarLevelIndex = null;
            });

            Navigator.pop(context);
          }
        }) ,
        TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text("Cancel",style:GoogleFonts.nunitoSans(color:Colors.green,fontWeight:FontWeight.w500,fontSize:13.0)))
      ],
    );
   });
  }
  );
  setState((){});
}






  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
      
        title: MediumText(text: "Sugar Level values"),
        centerTitle: true,
      ),

      body:BlocBuilder<UserSugarLevelBloc,UserSugarLevelStates>(
        builder: (context,state){
          if(state is GettingUserSugarLevel){
            return ThemeHelper().pageLoader();
          }else if(state is GettingUserSugarLevelSuccess){
            return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03),
            child: SingleChildScrollView(
              child:Column(
                children: state.sugarLevels.map((level){
                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 5.0),
                    decoration: ThemeHelper().containerDecoration2(),
                    padding: ThemeHelper().widgetPadding(horizontal: 20.0, vertical: 15.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MediumText(text: "${level.value} mg/dL"),
                             GestureDetector(
                              onTap:(){
                               setState(() {
                                activeSugarLevel = level;
                                activeSugarLevelIndex  = state.sugarLevels.indexOf(level);
                               });
                               confirmDelete();
                              },
                              child: Image(image:AssetImage(AppImages.deleteIcon),width:20.0),
                            )
                          ],
                        ),
        
                        Row(
                          children: [
                            MediumText(text: "Date Saved : ${DateTime.fromMillisecondsSinceEpoch(level.createdAt)}")
                          ],
                        )
                      ],
                    ),
                  );
                }).toList(),
              ) ,
            ),
          ),
        );
          }else{
            return const SizedBox();
          }
        },

       
      )
    );
  }
}