import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/weight.dart';
import 'package:degesh/presentation/user/records/blocs/delete_weight_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/delete_weight_states.dart';
import 'package:degesh/presentation/user/records/blocs/user_weight_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_weight_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';


class WeightValues extends StatefulWidget {
  const WeightValues({super.key});

  @override
  State<WeightValues> createState() => _WeightValuesState();
}

class _WeightValuesState extends State<WeightValues> {
  _WeightValuesState();
  Weight? activeWeight;
  int? activeWeightIndex;

  
confirmDelete() async{
await showDialog(context: context, 
  builder: (BuildContext context){
   return StatefulBuilder(builder: (BuildContext context,setstate){
      return AlertDialog(
      title: MediumText(text:"Confirm Delete"),
      content:Text("Are you sure you want to delete this weight test"),
      actions: [
      BlocConsumer<DeleteWeightBloc,DeleteWeightStates>(
        builder: (context,state){
          if(state is DeletingWeight){
            return  TextButton(onPressed: () async{}, child:Text("Deleting...",style:GoogleFonts.nunitoSans(color:Colors.red,fontSize:12.0,fontWeight:FontWeight.w500)));
          }else{
            return  TextButton(onPressed: () async{
              final deleteWeightBloc = context.read<DeleteWeightBloc>();
              deleteWeightBloc.deleteWeight(activeWeight!,activeWeightIndex!);
            }, child:Text("Delete",style:GoogleFonts.nunitoSans(color:Colors.red,fontWeight:FontWeight.w500,fontSize:13.0)));
          }
        }, 
        listener: (context,state) async{
          if(state is DeleteWeightError){
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
          }else if(state is DeleteWeightSuccess){
           final userWeightBloc = context.read<UserWeightBloc>();
          await userWeightBloc.removeWeight(state.weightIndex);
            setstate((){
              activeWeight = null;
              activeWeightIndex = null;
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
      
        title: MediumText(text: "Weight values"),
        centerTitle: true,
      ),

      body:BlocBuilder<UserWeightBloc,UserWeightStates>(
        builder: (context,state){
          if(state is GettingWeight){
            return CircularProgressIndicator();
          }else if(state is GettingWeightSuccess){
            return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03),
            child: SingleChildScrollView(
              child:Column(
                children: state.weights.map((weight){
                  return Container(
                    margin: EdgeInsets.symmetric(vertical: 5.0),
                    decoration: ThemeHelper().containerDecoration2(),
                    padding: ThemeHelper().widgetPadding(horizontal: 20.0, vertical: 15.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MediumText(text: "${weight.value}kg"),
                             GestureDetector(
                              onTap:(){
                               setState(() {
                                 activeWeight = weight;
                                 activeWeightIndex = state.weights.indexOf(weight);
                               });
                               confirmDelete();
                              },
                              child: Image(image:AssetImage(AppImages.deleteIcon),width:20.0),
                            )
                          ],
                        ),
        
                        Row(
                          children: [
                            MediumText(text: "Date Saved : ${DateTime.fromMillisecondsSinceEpoch(weight.createdAt)}")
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