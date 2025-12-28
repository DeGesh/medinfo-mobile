import 'package:country_state_city_pro/country_state_city_pro.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/bigtext.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/presentation/auth/bloc/signup_bloc.dart';
import 'package:degesh/presentation/auth/bloc/signup_states.dart';
import 'package:degesh/presentation/auth/pages/login.dart';
import 'package:degesh/presentation/auth/pages/terms.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
 final TextEditingController nameController = TextEditingController();
 final TextEditingController emailController = TextEditingController();
 final TextEditingController phoneController = TextEditingController();
 final TextEditingController passwordController = TextEditingController();
 final TextEditingController titleController = TextEditingController();
 List userTypes = ["Organization","Personal User"];
 dynamic userType = "Personal User";
  final TextEditingController  userCountry = TextEditingController();
  final TextEditingController userState = TextEditingController();
 final TextEditingController userCity = TextEditingController();
  String? phone;
   String? countryCode;
   bool obscureText = true;

final GlobalKey<FormState> formkey = GlobalKey<FormState>();

  

   signup() async{
    final signupBloc = context.read<SignupBloc>();
    if(!formkey.currentState!.validate()){
      return;
    }else{
      formkey.currentState!.save();
        if(userCountry.text.isEmpty || userState.text.isEmpty || userCity.text.isEmpty){
          ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("please select your country,city and state"));
        }else if(phoneController.text.isEmpty){
            ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("please enter your phone number"));
        }
        else{
            var user = {
        "title" : titleController.text,
       "name" : nameController.text,
      "email" : emailController.text,
      "phone" : countryCode! + phoneController.text,
      "country" : userCountry.text,
      "state" : userState.text,
      "city" : userCity.text,
      "password" : passwordController.text,
      "usertype" : userType,
      "terms" : true,
      "online_status" : "ffline"
    };
      signupBloc.createAccount(user);
        }
    }
   }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
   
      body:SafeArea(
        child: Container(
          padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
          child: ListView(
            children: [
              SizedBox(height: MediaQuery.of(context).size.height * 0.06),
                Center(
                child: CircleAvatar(
                  radius:40.0,
                  backgroundImage: AssetImage(AppImages.appLogo),
                ),
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  BigText(text: "Signup")
                ],
              ),

            const  Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SmallText(text: "Enter your registration details below")
              ],
             ),

           

             SizedBox(
              height:MediaQuery.of(context).size.height * 0.03,
             ),


             Form(
              key:formkey,
               child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                    const MediumText(text: "Select Account Type"),
                           Container(
                width:double.maxFinite,
                     margin:const EdgeInsets.only(bottom:15.0,top:5.0),
                     padding:const EdgeInsets.only(left:10.0,right:10.0),
                      decoration:BoxDecoration(
                       borderRadius:BorderRadius.circular(20.0),
                       border:Border.all(
                         color:Colors.grey,width:1.0
                       ),
                      
                      ),
                     child: DropdownButtonHideUnderline(
                       child: DropdownButton(
                         value:userType,
                         items: userTypes.map((item){
                           return DropdownMenuItem(value:item,child: Text("$item",style:GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0)));
                         }).toList(), 
                         onChanged: (value){
                           setState(() {
                userType = value;
                           });
                         }
                         ),
                     )
                   ),
               
                     const Row(
                children: [
                  MediumText(text: "Title")
                ],
                           ),
                           const SizedBox(height: 5.0),
                           TextFormField(
                            textCapitalization: TextCapitalization.words,
                keyboardType: TextInputType.text,
                controller: titleController,
                style:inputStyle(),
                validator:(value){
                  if(value!.isEmpty){
                   return "please enter your title";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText:  "Enter your Title (e.g Dr)"
                ),
                           ),
               
                           ThemeHelper().gap(context, 0.02),
               
               
               
               
                           const Row(
                children: [
                  MediumText(text: "Fullname")
                ],
                           ),
                           const SizedBox(height:5.0),
                           TextFormField(
                keyboardType: TextInputType.name,
                textCapitalization: TextCapitalization.words,
                controller: nameController,
                style:inputStyle(),
               
                validator: (value){
                  if(value!.isEmpty){
                    return "please enter your fullname";
                  }
                  return null;
                },
                decoration:InputDecoration(
                  hintText: "Enter your fullname"
                )
                           ),
                          
               
                          ThemeHelper().gap(context, 0.02),
               
                  const Row(
                children: [
                  MediumText(text: "Email")
                ],
                           ),
                           const SizedBox(height: 5.0),
                           TextFormField(
                keyboardType: TextInputType.emailAddress,
                controller:emailController,
                style:inputStyle(),
                validator: (value){
                  if(value!.isEmpty){
                    return "please enter your email";
               
                  }
               
                   if(!RegExp(
                        r"^([a-zA-Z0-9_\-\.]+)@([a-zA-Z0-9_\-\.]+)\.([a-zA-Z]{2,5})$")
                    .hasMatch(value)){
                      return "Please enter a valid email";
                    }
               
                  return null;
                },
                decoration: InputDecoration(
                  hintText: "Enter your email"
                ),
                           ),

               ThemeHelper().gap(context, 0.02),
               
                         
               
               const MediumText(text: "Country"),
                const SizedBox(height: 10.0),
               
               CountryStateCityPicker(
                  country: userCountry,
                  state: userState,
                  city: userCity,
                  dialogColor: Colors.grey.shade200,
                  textFieldDecoration: InputDecoration(
                    prefixStyle: GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0),
                    labelStyle: GoogleFonts.nunitoSans(fontSize:12.0),
                    hintStyle: GoogleFonts.nunitoSans(fontSize:12.0,fontWeight:FontWeight.w500),
                    fillColor: Colors.transparent,
                    filled: true,
                    suffixIcon: const Icon(Icons.arrow_downward_rounded,size:20.0),
                    border: OutlineInputBorder(
                           borderSide: const BorderSide(color: Colors.grey),
                           borderRadius: BorderRadius.circular(20.0),
                       )
                    
                    )
                           ),
               
                           const SizedBox(height: 15.0),
               
               
               
               
               
               
               const Row(
                children: [
                  MediumText(text: "Phone")
                ],
                           ),


                


                         Container(
                    width:double.maxFinite,
                    margin: const EdgeInsets.only(top:5.0,bottom:10.0),
                    child: IntlPhoneField(
                      
                      keyboardType: TextInputType.phone,
                      onCountryChanged: (country){
                        setState(() {
                          countryCode = "+"+country.dialCode;
                        });
                       
                      },
                      style: GoogleFonts.nunitoSans(fontSize:12.0,fontWeight: FontWeight.w600),
                      controller: phoneController,
                     
                       decoration:InputDecoration(
                       enabledBorder:OutlineInputBorder(
                           borderSide: const BorderSide(color: Colors.grey),
                           borderRadius: BorderRadius.circular(20.0),
                       ) ,
                       border: OutlineInputBorder(
                           borderSide: const BorderSide(color: Colors.grey),
                           borderRadius: BorderRadius.circular(20.0),
                       ),
                   )
                    )
                  ),
               
                           
               
                   MediumText(text: "Password"),
                   const SizedBox(height:5.0),
                    TextFormField(
                      keyboardType: TextInputType.visiblePassword,
                      controller: passwordController,
                      style:inputStyle(),
                      obscureText: obscureText,
                      validator: (value){
                        if(value!.isEmpty){
                          return "please enter your password";
                        }
                        return null;
                      },
                      decoration:InputDecoration(
                        suffixIcon: IconButton(onPressed: (){
                          setState(() {
                            obscureText = !obscureText;
                          });
                        }, icon: obscureText == true ? Icon(Icons.visibility_off,color:Colors.black,size:20.0) : Icon(Icons.visibility,color:Colors.black,size:20.0))
                      )
                     ),


                     ThemeHelper().gap(context,0.03),
                   
               
               
               
               SizedBox(
                width:double.maxFinite,
                 child: BlocConsumer<SignupBloc,SignupStates>(
                  builder: (context,state){
                    if(state is SigningUp){
                      return BigButton(context, text: "Create Account", pressed: (){
                  
                 }, isLoading:true);
                    }else{
                      return BigButton(context, text: "Create Account", pressed: (){
                  signup();
                 }, isLoading: false);
                    }
                  }, 
                  listener: (context,state){
                    if(state is SignupError){
                      ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                    }else if(state is SignupSuccess){
                      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => TermsAndCondition(uid: state.uid,password: state.password)),(route) => false);
                    }
                  }),
               ),
               const SizedBox(height:20.0),
                ],
               ),
             ),

             GestureDetector(
              onTap:(){
                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const Login()), (route) => false);
              },
               child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MediumText(text: "Already have an account ?"),
                  MediumText(text: "Login")
                ],
               ),
             ),

             const SizedBox(height:40.0),
            ],
          ),
        ),
      )
    );
  }
}