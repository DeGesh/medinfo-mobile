import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/blood_pressure.dart';
import 'package:degesh/presentation/user/records/blocs/delete_blood_pressure_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/delete_blood_pressure_states.dart';
import 'package:degesh/presentation/user/records/blocs/user_blood_pressure_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_blood_pressure_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';


class BloodPressureValues extends StatefulWidget {
  const BloodPressureValues({super.key});

  @override
  State<BloodPressureValues> createState() => _BloodPressureValuesState();
}

class _BloodPressureValuesState extends State<BloodPressureValues> {
  _BloodPressureValuesState();
  BloodPressure? activeBloodPressure;
  int? activeBloodPressureIndex;

  
confirmDelete() async{
await showDialog(context: context, 
  builder: (BuildContext context){
   return StatefulBuilder(builder: (BuildContext context,setstate){
      return AlertDialog(
      title: MediumText(text:"Confirm Delete"),
      content:Text("Are you sure you want to delete this blood pressure test"),
      actions: [
      BlocConsumer<DeleteBloodPressureBloc,DeleteBloodPressureStates>(
        builder: (context,state){
          if(state is DeletingBloodPressure){
            return  TextButton(onPressed: () async{}, child:Text("Deleting...",style:GoogleFonts.nunitoSans(color:Colors.red,fontSize:12.0,fontWeight:FontWeight.w500)));
          }else{
            return  TextButton(onPressed: () async{
              final deleteBloodPressureBloc = context.read<DeleteBloodPressureBloc>();
              deleteBloodPressureBloc.deleteBloodPressure(activeBloodPressure!,activeBloodPressureIndex!);
            }, child:Text("Delete",style:GoogleFonts.nunitoSans(color:Colors.red,fontWeight:FontWeight.w500,fontSize:13.0)));
          }
        }, 
        listener: (context,state) async{
          if(state is DeleteBloodPressureError){
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
          }else if(state is DeleteBloodPressureSuccess){
           final userBloodPressureBloc = context.read<UserBloodPressureBloc>();
          await userBloodPressureBloc.removeBloodPressure(state.bloodPressureIndex);
            setstate((){
              activeBloodPressure = null;
              activeBloodPressureIndex = null;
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
      
        title: MediumText(text: "Blood Pressure values"),
        centerTitle: true,
      ),

      body:BlocBuilder<UserBloodPressureBloc,UserBloodPressureStates>(
        builder: (context,state){
          if(state is GettingBloodPressures){
            return ThemeHelper().pageLoader();
          }else if(state is GettingBloodPressureSuccess){
            return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03),
            child: SingleChildScrollView(
              child:Column(
                children: state.bloodPressures.map((pressure){
                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 5.0),
                    decoration: ThemeHelper().containerDecoration2(),
                    padding: ThemeHelper().widgetPadding(horizontal: 20.0, vertical: 15.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MediumText(text: "${pressure.value}mm Hg"),
                             GestureDetector(
                              onTap:(){
                               setState(() {
                                 activeBloodPressure = pressure;
                                 activeBloodPressureIndex = state.bloodPressures.indexOf(pressure);
                               });
                               confirmDelete();
                              },
                              child: Image(image:AssetImage(AppImages.deleteIcon),width:20.0),
                            )
                          ],
                        ),
        
                        Row(
                          children: [
                            MediumText(text: "Date Saved : ${DateTime.fromMillisecondsSinceEpoch(pressure.createdAt)}")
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