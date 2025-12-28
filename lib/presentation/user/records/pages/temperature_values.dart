import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/temperature.dart';
import 'package:degesh/presentation/user/records/blocs/delete_temperature_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/delete_temperature_states.dart';
import 'package:degesh/presentation/user/records/blocs/delete_weight_states.dart';
import 'package:degesh/presentation/user/records/blocs/user_temperature_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_temperature_states.dart';
import 'package:degesh/presentation/user/records/blocs/user_weight_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';


class TemperatureValues extends StatefulWidget {
  const TemperatureValues({super.key});

  @override
  State<TemperatureValues> createState() => _TemperatureValuesState();
}

class _TemperatureValuesState extends State<TemperatureValues> {
  _TemperatureValuesState();
  Temperature? activeTemperature;
  int? activeTemperatureIndex;



  confirmDelete() async{
await showDialog(context: context, 
  builder: (BuildContext context){
   return StatefulBuilder(builder: (BuildContext context,setstate){
      return AlertDialog(
      title: MediumText(text:"Confirm Delete"),
      content:Text("Are you sure you want to delete this temperature test"),
      actions: [
      BlocConsumer<DeleteTemperatureBloc,DeleteTemperatureStates>(
        builder: (context,state){
          if(state is DeletingTemperature){
            return  TextButton(onPressed: () async{}, child:Text("Deleting...",style:GoogleFonts.nunitoSans(color:Colors.red,fontSize:12.0,fontWeight:FontWeight.w500)));
          }else{
            return  TextButton(onPressed: () async{
              final deleteTemperatureBloc = context.read<DeleteTemperatureBloc>();
              deleteTemperatureBloc.DeleteTemperature(activeTemperature!,activeTemperatureIndex!);
            }, child:Text("Delete",style:GoogleFonts.nunitoSans(color:Colors.red,fontWeight:FontWeight.w500,fontSize:13.0)));
          }
        }, 
        listener: (context,state) async{
          if(state is DeleteTemperatureError){
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
          }else if(state is DeleteTemperatureSuccess){
           final userTemperatureBloc = context.read<UserTemperatureBloc>();
          await userTemperatureBloc.removeTemperature(state.temperatureIndex);
            setstate((){
              activeTemperature = null;
              activeTemperatureIndex = null;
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
      
        title: MediumText(text: "Temperature values"),
        centerTitle: true,
      ),

      body:BlocBuilder<UserTemperatureBloc,UserTemperatureStates>(
        builder: (context,state){
          if(state is GettingUserTemperature){
            return ThemeHelper().pageLoader();
          }else if(state is GettingUserTemperatureSuccess) {
            return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03),
            child: SingleChildScrollView(
              child:Column(
                children: state.temperatures.map((temperature){
                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 5.0),
                    decoration: ThemeHelper().containerDecoration2(),
                    padding: ThemeHelper().widgetPadding(horizontal: 20.0, vertical: 15.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MediumText(text: "${temperature.value}C"),
                            GestureDetector(
                              onTap:(){
                                setState(() {
                                  activeTemperature = temperature;
                                  activeTemperatureIndex = state.temperatures.indexOf(temperature);
                                });
                                confirmDelete();
                              },
                              child: Image(image:AssetImage(AppImages.deleteIcon),width:20.0),
                            )
                          ],
                        ),
        
                        Row(
                          children: [
                            MediumText(text: "Date Saved : ${DateTime.fromMillisecondsSinceEpoch(temperature.createdAt)}")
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