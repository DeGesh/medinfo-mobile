
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/presentation/auth/bloc/signup_bloc.dart';
import 'package:degesh/presentation/auth/bloc/signup_states.dart';
import 'package:degesh/presentation/auth/pages/picture.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TermsAndCondition extends StatefulWidget {
  final String uid;
  final String password;
  const TermsAndCondition({super.key,required this.uid,required this.password});

  @override
  State<TermsAndCondition> createState() => _TermsAndConditionState(uid,password);
}

class _TermsAndConditionState extends State<TermsAndCondition> {
  String? uid;
  String? password;
  _TermsAndConditionState(this.uid,this.password);
  bool checkBoxValue = false;

  updateTermsAndCondition() async{
   final signupBloc = context.read<SignupBloc>();
   if(checkBoxValue == false){
    ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("please check the box to agree to our terms and condition"));
   }else{
     signupBloc.updateTerms(uid!,password!);
   }
  

  }


  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Constants().primaryBackground,
      ),
      body:SafeArea(
        child: Container(
          padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
          child: ListView(
            children: [
              ThemeHelper().gap(context,0.03),
              const Row(
                children: [
                  MediumText(text: "Terms and Condition"),
                ],
              ),
          
              ThemeHelper().gap(context, 0.02),
              const Row(
                children: [
                  Expanded(
                    child: SmallText(text: "These terms and conditions (“User Terms”) read with the Privacy Policy available on the Application constitutes a legal binding agreement (“Agreement”) between You and Medinfo and shall apply to and govern Your visit to and use, of the Application (whether in the capacity of an user or a Practitioner) and any of its products or services whether through a computer or a mobile phone as well as to all information, recommendations and or Services provided to You on or through the Application. This Agreement defines the terms and conditions under which you are allowed to use the Application and describes the manner in which we shall treat your account while you are registered as a member with us. This User Terms apply  to the Services made available by Medinfo on the Application including various products offered by Medinfo, the Services rendered by Practitioners listed on the Application, to various users including medical practitioners and other users/visitors of the Application. We reserve the right to store information on a User’s computer in the form of “cookie” or similar file for purposes of modifying the Application to reflect the User’s preference. Medinfo shall try and ensure that all information that is provided on the Application with respect to policies / products/Services are accurate in all respects and are kept up to date. However, Medinfo does not guarantee the timeliness, accuracy, completeness, reliability or content of the information and any changes that are made with respect to the same and the visitor/Customer is required to check the accuracy of the same with the office of Medinfo."),
                  )
                ],
              ),

              ThemeHelper().gap(context, 0.01),

             const  Row(
                children: [Expanded(child: SmallText(text: "Medinfo’s performance to this Agreement is subject to existing laws and legal process, and nothing contained in this Agreement is in derogation of Medinfo’s right to comply with governmental, court and law enforcement directions relating to the use of this Application or information provided to/gathered by Medinfo vis-à-vis such use."))],
              ),


              ThemeHelper().gap(context, 0.01),
             
             const Row(
              children: [
                Expanded(
                  child: SmallText(text: "Medinfo may introduce new services in relation to the Application from time to time. The existence and availability of the new services will be notified on the Application as and when they become available and any revisions in the Terms & Conditions will take place in accordance with these Terms & Conditions. In addition, Medinfo may also publish notices of general nature, which are applicable to all visitors or Customers in a newspaper or on its Application. Such notices will have the same effect as a notice served individually to each visitor or Customer."),
                )
              ],
             ),

             ThemeHelper().gap(context,0.01),

             Row(
             
              children: [
                Checkbox(value: checkBoxValue, onChanged: (value){
                  setState(() {
                    checkBoxValue = !checkBoxValue;
                    //isLoading = false;
                  });
                }),

                const MediumText(text: "I agree to terms and condition")
              ],
             ),

             ThemeHelper().gap(context, 0.01),

             SizedBox(width:double.maxFinite,
             child: BlocConsumer<SignupBloc,SignupStates>(
              builder: (context,state){
                if(state is UpdatingTerm){
                  return  BigButton(context, text: "Save", pressed: (){
             }, isLoading: true);
                }else{
                  return  BigButton(context, text: "Save", pressed: (){
              updateTermsAndCondition();
             }, isLoading: false);
                }
              }, 
              listener: (context,state){
                if(state is UpdatingTermError){
                  ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                }else if(state is UpdatingTermSuccess){
                  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => ImageUpload(uid: state.uid,password: password!)), (route) => false);
                }
              }),
             ),

             ThemeHelper().gap(context, 0.04)
              
            ],
          ),
        ),
      )
    );
  }
}