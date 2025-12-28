
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/bigtext.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/auth/bloc/login_bloc.dart';
import 'package:degesh/presentation/auth/bloc/login_states.dart';
import 'package:degesh/presentation/auth/pages/signup.dart';
import 'package:degesh/presentation/director/dashboard/pages/director_dashboard.dart';
import 'package:degesh/presentation/user/dashboard/pages/dashboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';


class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
 final TextEditingController phoneController = TextEditingController();
 final TextEditingController passwordController = TextEditingController();
 bool obscureText = true;
 final GlobalKey<FormState> formkey = GlobalKey<FormState>();






login() async{
  final loginBloc = context.read<LoginBloc>();
  if(!formkey.currentState!.validate()){
    return;
  }else{
    formkey.currentState!.save();
    loginBloc.loginUser(phoneController.text, passwordController.text);

  }
 
}


@override
void initState() {
    super.initState();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:SafeArea(
        child:Container(
          padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
          child: SingleChildScrollView(
            child: Form(
              key:formkey,
              child: Column(
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.05),
              
              
                  Center(
                    child: CircleAvatar(
                      radius:40.0,
                      backgroundImage: AssetImage(AppImages.appLogo),
                    ),
                  ),
              
                     SizedBox(height: MediaQuery.of(context).size.height * 0.05),
              
              
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      BigText(text: "Login")
                    ],
                  ),
              
                const  Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SmallText(text: "Enter your login details below")
                  ],
                 ),
              
                 SizedBox(
                  height:MediaQuery.of(context).size.height * 0.03,
                 ),
              
                  const Row(
                  children: [
                    MediumText(text: "Phone Number")
                  ],
                ),
                 const SizedBox(height:5.0),
                  TextFormField(
                    controller:phoneController,
                    style:inputStyle(),
                    decoration:InputDecoration(
                      hintText: "+44890875674"
                    ),
                    validator: (value){
                      if(value!.isEmpty){
                        return "please enter your phone number";
                      }
                      if(value.length < 12){
                        return "please enter a valid phone number";
                      }
                      return null;
                    },
                  ),


                  const SizedBox(height:20.0),


                   Row(
                     children: [
                       const MediumText(text: "Password"),
                     ],
                   ),
                   const SizedBox(height:5.0),
                   TextFormField(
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

                   const SizedBox(height:10.0),
              
                  GestureDetector(
                    onTap:(){
                     // Navigator.push(context,MaterialPageRoute(builder:(context) => const ForgotPassword()));
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text("Forgot Password?",style:GoogleFonts.nunitoSans(fontSize:14.0,fontWeight:FontWeight.w600,color:Constants().primaryBackground))
                      ],
                    ),
                  ),
              
                  ThemeHelper().gap(context,0.02),
              
                 BlocConsumer<LoginBloc,LoginStates>(
                  builder:(context,state){
                    if(state is LoggingUser){
                      return   SizedBox(
                        width:double.maxFinite,
                        child: BigButton(context, text: "Login", pressed: (){
                                           
                                          }, isLoading: true),
                      );
                    }else{
                      return   SizedBox(
                        width:double.maxFinite,
                        child: BigButton(context, text: "Login", pressed: (){
                                            login();
                                          }, isLoading: false),
                      );
                    }
                  } , 
                  listener: (context,state) async{
                    if(state is LoggingUserError){
                      ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                    }else if(state is LoggingUserSuccess){
                    final  authbloc = context.read<AuthBloc>();
                    await authbloc.updateAuth(state.user);
                      if(state.user.usertype == "Personal User"){
                        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => UserDashboard(selectedIndex: 0)), (route) => false);
                      }else if(state.user.usertype == "Organization"){
                        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => DirectorDashboard(selectedIndex: 0)), (route) => false);
                      }
                    }
                  }),
              
              
                  ThemeHelper().gap(context,0.02),
              
                   GestureDetector(
                    onTap:(){
                     Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const Signup()), (route) => false);
                    },
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MediumText(text: "Don't have an account?"),
                        MediumText(text: "signup")
                      ],
                    ),
                   )
                ],
              ),
            ),
          ),

        )
      )
    );
  }
}