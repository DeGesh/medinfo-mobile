
import 'package:degesh/common/helpers/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:intl/intl.dart';

class ThemeHelper {

  SnackBar errorMessage(String? message){
    return SnackBar(content:Text("$message",style:const TextStyle(
      color:Colors.white
    )));
   }


   SnackBar successMessage(BuildContext context,String? message,Widget route){
    return SnackBar(content:Text("$message"),
    duration: const Duration(days:365),
    action: SnackBarAction(
      label:"ok",
      onPressed: (){
        Navigator.push(context,MaterialPageRoute(builder:(context) => route ));
      },
    ),
    );
   }


 Center pageLoader(){
    return const Center(
      child: SpinKitDualRing(
        color:Color(0xFF20a840),
        size:30.0

      ),
    );
 }

 SpinKitDualRing paymentLoader(){
  return SpinKitDualRing(color:Constants().primaryBackground,size:20.0);
 }



 Center staffLoader(){
    return const Center(
      child: SpinKitDualRing(
        color:Color(0xFF1850F8),
        size:20.0

      ),
    );
 }



  Center buttonLoader(){
    return const Center(
      child: SpinKitDualRing(
        color:Color(0xFFEBFFFFFF),
        size:20.0

      ),
    );
 }


 SpinKitDualRing micLoader(){
    return const SpinKitDualRing(
        color:Colors.green,
        size:5.0

      );
 }



 IconThemeData appBarTheme(){
  return const IconThemeData(
    color:Color(0xFFFFFFFF)
  );
 }


 BoxDecoration containerDecoration(){
  return const BoxDecoration(
               // borderRadius:BorderRadius.circular(15.0),
                color:const Color(0xFFFFFFFF),
                /*boxShadow: const [
                  BoxShadow(color:Colors.grey,blurRadius: 2,offset:Offset(0,3)),
                  BoxShadow(color:Colors.grey,blurRadius: 2,offset:Offset(3,0)),
                   BoxShadow(color:Colors.grey,blurRadius: 2,offset:Offset(0,3))
                ]*/
              );
 }




 dynamic convertDate(int ts) {
var dt = DateTime.fromMillisecondsSinceEpoch(ts);
var day = DateFormat("EEEE").format(dt);
var month = DateFormat("MMMM").format(dt);
var numericaDay = DateFormat("d").format(dt);
var year = DateFormat("y").format(dt);
var date = DateFormat('hh:mm a').format(dt);
return "${day}, ${month} ${numericaDay} ${year} ${date}";
  }





 BoxDecoration containerDecoration2(){
  return  BoxDecoration(
               borderRadius:BorderRadius.circular(15.0),
                color:const Color(0xFFFFFFFF),
                /*boxShadow: const [
                  BoxShadow(color:Colors.grey,blurRadius: 2,offset:Offset(0,3)),
                  BoxShadow(color:Colors.grey,blurRadius: 2,offset:Offset(3,0)),
                   BoxShadow(color:Colors.grey,blurRadius: 2,offset:Offset(0,3))
                ]*/
              );
 }


  BoxDecoration containerDecoration3(){
  return  BoxDecoration(
               borderRadius:BorderRadius.circular(15.0),
                color:const Color(0xFFFFFFFF),
                boxShadow: const [
                  BoxShadow(color:Colors.black12,blurRadius: 2,offset:Offset(0,2)),
                  BoxShadow(color:Colors.black12,blurRadius: 2,offset:Offset(2,0)),
                   BoxShadow(color:Colors.black12,blurRadius: 2,offset:Offset(0,2))
                ]
              );
 }

 EdgeInsets widgetPadding({required double horizontal,required double vertical}){
  return EdgeInsets.symmetric(horizontal: horizontal,vertical: vertical);
 }

 SizedBox gap(BuildContext context,double space){
  return SizedBox(height: MediaQuery.of(context).size.height * space);
 }
}