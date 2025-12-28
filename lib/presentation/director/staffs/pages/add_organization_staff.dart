import 'package:country_state_city_pro/country_state_city_pro.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/bigtext.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/light_text.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/data/models/service.dart';
import 'package:degesh/data/models/specialization.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/data/models/staff_salary.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/director/staffs/blocs/add_staff_bloc.dart';
import 'package:degesh/presentation/director/staffs/pages/complete_organization_staff.dart';
import 'package:degesh/presentation/director/staffs/states/add_staff_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl_phone_field/intl_phone_field.dart';


class AddOrganizationStaff extends StatefulWidget {
  const AddOrganizationStaff({super.key});

  @override
  State<AddOrganizationStaff> createState() => _AddOrganizationStaffState();
}

class _AddOrganizationStaffState extends State<AddOrganizationStaff> {


   final TextEditingController titleController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
    final TextEditingController positionController = TextEditingController();
 final TextEditingController emailController = TextEditingController();
 final TextEditingController phoneController = TextEditingController();
 final TextEditingController passwordController = TextEditingController();
  final TextEditingController qualificationController = TextEditingController();
  final TextEditingController salary = TextEditingController();
  List<Service> specializations = [];
  Service? specialization;
  final TextEditingController  userCountry = TextEditingController();
  final TextEditingController userState = TextEditingController();
  final TextEditingController userCity = TextEditingController();
  String? phone;
   String? countryCode = "+1";
   bool isLoading = false;
   dynamic level =  "Senior Staff";
   List levels = ["Senior Staff","Middle Staff","Junior Staff"];
     List paymentTypes = ["Hourly",'Weekly',"Monthly"];
     dynamic paymentType = "Hourly";
    Organization? organization;
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();
  bool obscureText = true;

 




 addStaff() async{

  if(!formkey.currentState!.validate()){
    return;
  }else if(userCountry.text.isEmpty  || userState.text.isEmpty || userCity.text.isEmpty){
    ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("please complete country data"));
  }else if(phoneController.text.isEmpty){
    ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("please enter staff phone number"));
  }else{
    formkey.currentState!.save();
      var user = {
        "title" : titleController.text,
       "name" : nameController.text,
      "email" : emailController.text,
      "phone" : countryCode! + phoneController.text,
      "country" : userCountry.text,
      "state" : userState.text,
      "city" : userCity.text,
      "password" : passwordController.text,
      "usertype" : "Staff",
      "terms" : true,
      "online_status" : "offline"
    };

    Staff staff = Staff(id: "", about: "", level: level, organizationId: organization!.id, qualification: qualificationController.text, rating: 1, reviews: 0, specialization: specialization!.name, status: "pending");
    StaffSalary staffSalary = StaffSalary(id: DateTime.now().millisecondsSinceEpoch.toString(), 
    amount: double.parse(salary.text), organizationId: organization!.id, 
    paymentMethod: paymentType, 
    staffId: "");

    final addStaffBloc = context.read<AddStaffBloc>();
    addStaffBloc.addStaff(staff, user, staffSalary);
  }
   }
 
 
 @override
 void initState() {
    super.initState();
  setState(() {
    organization = context.read<DirectorDashboardBloc>().organizationData;
    specializations = context.read<AddStaffBloc>().services;
    specialization = context.read<AddStaffBloc>().service;
    
  });

  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      appBar:AppBar(
        iconTheme: const IconThemeData(color:Color(0xFFFFFFFF)),
        backgroundColor: Constants().primaryBackground,
        title: const LightText(text: "Add new staff"),
        centerTitle: true,
      ),
      body:SafeArea(
        child: Container(
          padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
          child: SingleChildScrollView(
            child: Form(
              key:formkey,
              child: Column(
                children: [
                  ThemeHelper().gap(context, 0.05),
                  const BigText(text: "Add new staff"),
                  const SmallText(text: "Fill new staff details below"),
              
                  ThemeHelper().gap(context, 0.05),
              
                   const Row(
                  children: [
                    MediumText(text: "Title")
                  ],
                ),
                const SizedBox(height:5.0),
                TextFormField(
                  controller: titleController,keyboardType:TextInputType.text,
                  textCapitalization: TextCapitalization.words,
                  decoration:InputDecoration(
                    hintText: "Enter staff title (e.g Dr)"
                  ),
                  style:inputStyle(),
                  validator:(value){
                    if(value!.isEmpty){
                      return "please enter staff title";
                    }
                    return null;
                  }
                  ),

                  ThemeHelper().gap(context, 0.03),
              
              
                    const Row(
                  children: [
                    MediumText(text: "Fullname")
                  ],
                ),
                const SizedBox(height:5.0),
                TextFormField(controller: nameController,keyboardType:TextInputType.text,
                  textCapitalization: TextCapitalization.words,
                style:inputStyle(),
                validator:(value){
                  if(value!.isEmpty){
                    return "please enter staff fullname";
                  }
                  return null;
                },
                decoration:InputDecoration(
                  hintText: "Enter staff fullname"
                )
                ),

                ThemeHelper().gap(context, 0.03),
              
                const Row(
                  children: [
                    MediumText(text: "Position")
                  ],
                ),const SizedBox(height:5.0),
                TextFormField(controller: positionController,
                  textCapitalization: TextCapitalization.words,
                keyboardType:TextInputType.text,
                style:inputStyle(),
                validator:(value){
                  if(value!.isEmpty){
                    return "please enter staff position";
                  }
                  return null;
                },
                decoration:InputDecoration(
                  hintText: "Enter staff position in the organization"
                )
                ),

                ThemeHelper().gap(context, 0.03),
              
              
              
              
                    const Row(
                  children: [
                    MediumText(text: "Email")
                  ],
                ),
                const SizedBox(height:5.0),
                TextFormField(controller: emailController,keyboardType:TextInputType.emailAddress,
                style:inputStyle(),
                validator:(value){
                  if(value!.isEmpty){
                    return "please enter staff email";
                  }

                   if(!RegExp(
                        r"^([a-zA-Z0-9_\-\.]+)@([a-zA-Z0-9_\-\.]+)\.([a-zA-Z]{2,5})$")
                    .hasMatch(value)){
                      return "Please enter a valid email";
                    }

                  return null;
                },
                decoration:InputDecoration(
                  hintText: "Enter staff email"
                )
                ),

                ThemeHelper().gap(context, 0.03),
              
                 Row(
                   children: [
                     const MediumText(text: "Country"),
                   ],
                 ),
                 const SizedBox(height:5.0),
                      
                   CountryStateCityPicker(
                    country: userCountry,
                    state: userState,
                    city: userCity,
                    dialogColor: Colors.grey.shade200,
                    textFieldDecoration: InputDecoration(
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
               
                ThemeHelper().gap(context, 0.03),
              
              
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
                        style: GoogleFonts.nunitoSans(fontSize:14.0,fontWeight: FontWeight.w900),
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

                     Row( children: [
                          const MediumText(text: "Specialization"),
                               ],
                             ),


                     Container(
                    width:double.maxFinite,
                    margin:const EdgeInsets.only(top:5.0),
                    padding:const EdgeInsets.only(left:10.0,right:10.0),
                     decoration:BoxDecoration(
                      borderRadius:BorderRadius.circular(20.0),
                      border:Border.all(
              color:Colors.grey,width:1.0
                      ),
                      color:Colors.transparent
                     ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton(
              value:specialization,
              items: specializations.map((item){
                return DropdownMenuItem(child: Text("${item.name}",style:GoogleFonts.nunitoSans(color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0)),value:item);
              }).toList(), 
              onChanged: (value) async{
               setState(() {
                 specialization = value;
               });
              }
              ),
                    )
                  )

                  ,
             

                 ThemeHelper().gap(context, 0.03),

              
                   Row(
                     children: [
                       const MediumText(text: "Qualification"),
                     ],
                   ),
                   const SizedBox(height:5.0),
                   TextFormField(controller: qualificationController,
                   keyboardType: TextInputType.text,
                   style:inputStyle(),
                   validator:(value){
                    if(value!.isEmpty){
                      return "please enter staff qualification";
                    }
                    return null;
                   },
                   decoration:InputDecoration(
                    hintText:"E.g Phd"
                   )
                   ),


                   ThemeHelper().gap(context, 0.03),
              
              
                    Row(
                      children: [
                        const MediumText(text: "Level"),
                      ],
                    ),
                Container(
                    margin:const EdgeInsets.only(top:5.0),
                    width: double.maxFinite,
                    padding:const EdgeInsets.only(left:10.0,right:10.0),
                     decoration:BoxDecoration(
                      borderRadius:BorderRadius.circular(20.0),
                      border:Border.all(
              color:Colors.grey,width:1.0
                      ),
                      color:Colors.transparent
                     ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton(
              value:level,
              items: levels.map((item){
                return DropdownMenuItem(child: Text("$item",style:TextStyle(fontFamily: Constants().font,color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0)),value:item);
              }).toList(), 
              onChanged: (value){
                setState(() {
                  level = value;
                });
              }
              ),
                    )
                  ),


                  ThemeHelper().gap(context, 0.03),
              
              
                    Row(
                      children: [
                        const MediumText(text: "Salary/Wage Structure"),
                      ],
                    ),
                Container(
                  width:double.maxFinite,
                    margin:const EdgeInsets.only(top:5),
                    padding:const EdgeInsets.only(left:10.0,right:10.0),
                     decoration:BoxDecoration(
                      borderRadius:BorderRadius.circular(20.0),
                      border:Border.all(
              color:Colors.grey,width:1.0
                      ),
                      color:Colors.transparent
                     ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton(
              value:paymentType,
              items: paymentTypes.map((item){
                return DropdownMenuItem(child: Text("$item",style:TextStyle(fontFamily: Constants().font,color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0)),value:item);
              }).toList(), 
              onChanged: (value){
                setState(() {
                  paymentType = value;
                });
              }
              ),
                    )
                  ),
              
               ThemeHelper().gap(context, 0.03),
              
                  
                   Row(
                     children: [
                       const MediumText(text: "Salary/Wages"),
                     ],
                   ),
                   const SizedBox(height:5.0),
                   TextFormField(controller: salary,keyboardType: TextInputType.number,
                   style:inputStyle(),
                   validator: (value){
                    if(value!.isEmpty){
                      return "please add staff salary/wages";
                    }
                    return null;
                   },
                   decoration: InputDecoration(
                    hintText:"E.g 1000"
                   ),
                   ),


                   ThemeHelper().gap(context,0.03),
              
              
              
              
                   Row(
                     children: [
                       MediumText(text: "Password"),
                     ],
                   ),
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
                   child: BlocConsumer<AddStaffBloc,AddStaffStates>(builder:(context,state){
                    if(state is AddingStaff){
                      return BigButton(context, text: "Add Staff", pressed: (){
                   }, isLoading: true);
                    }else{
                      return BigButton(context, text: "Add Staff", pressed: (){
                    addStaff();
                   }, isLoading: false);
                    }
                   },
                   listener: (context,state){
                    if(state is AddStaffError){
                      ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                    }else if(state is AddStaffSuccess){
                      Navigator.push(context,MaterialPageRoute(builder: (context) => CompleteOrganizationStaff(uid: state.uid)));
                    }
                   },
                   ),
                 ),
                 const SizedBox(height:20.0),
              
              
              
                ],
              ),
            ),
          ),
        ),
      )
    );
  }
}