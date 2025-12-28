import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/input_style.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/data/models/staff_salary.dart';
import 'package:degesh/presentation/director/staffs/blocs/director_staff_payment_bloc.dart';
import 'package:degesh/presentation/director/staffs/states/director_staff_payment_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditSalary extends StatefulWidget {
  final StaffSalary salary;
  const EditSalary({super.key,required this.salary});

  @override
  State<EditSalary> createState() => _EditSalaryState(salary);
}

class _EditSalaryState extends State<EditSalary> {
  StaffSalary? salary;
  _EditSalaryState(this.salary);
 dynamic paymentType;
 final TextEditingController amountController = TextEditingController();
 List paymentTypes = ["Hourly",'Weekly',"Monthly"];
 final GlobalKey<FormState> formkey = GlobalKey<FormState>();


 updateSalary() {
   if(!formkey.currentState!.validate()){
    return;
   }else{
    formkey.currentState!.save();
    final directorStaffPaymentBloc = context.read<DirectorStaffPaymentBloc>();
    directorStaffPaymentBloc.UpdateSalary(salary!, paymentType, double.parse(amountController.text));
   }
 }




 @override
  void initState() {
    super.initState();
    setState(() {
      paymentType = salary!.paymentMethod;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:MediumText(text:"Update Staff Salary")
      ),
      body:SafeArea(
        child: SingleChildScrollView(
          child: Container(
          height: MediaQuery.of(context).size.height * 0.7,
          padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.05,vertical: 10.0),
          child: Form(
            key:formkey,
            child: Column(
              children: [
                ThemeHelper().gap(context,0.05),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MediumText(text: "Update staff salary details")
                  ],
                ),
              
            
            
            ThemeHelper().gap(context, 0.03),
                Row(
                  children: [
                    const MediumText(text: "Select Payment Type"),
                  ],
                ),
            
                const SizedBox(height:5.0),
                 Container(
                  width:double.maxFinite,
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
               // disabledHint: Text("Filter Bookings",style:TextStyle(fontFamily: Constants().font,fontSize:14.0,fontWeight:FontWeight.bold,color:Colors.black)),
                items: paymentTypes.map((type){
                 if(type != paymentType){
                  return   DropdownMenuItem(value:"$type",child: Text("$type",style:TextStyle(fontFamily: Constants().font,color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0)));
                 }else{
                  return  DropdownMenuItem(value:"$paymentType",child: Text("$paymentType",style:TextStyle(fontFamily: Constants().font,color:Colors.black,fontWeight:FontWeight.w400,fontSize:12.0)));
                 }
                }).toList(), onChanged: (value){
                setState((){
                  paymentType = value;
                }); 
               
                 }),
            ),
                    ),
            
            
            ThemeHelper().gap(context, 0.03),
            
                    Row(
            children: [
              const MediumText(text: "Salary Amount"),
            ],
                    ),
                    const SizedBox(height: 5.0),
                    TextFormField(controller: amountController,keyboardType:TextInputType.number,
                    style:inputStyle(),
                    decoration:InputDecoration(
                   hintText: "${salary!.amount}"
                    ),
                    validator:(value){
                      if(value!.isEmpty){
                        return "please enter new salary";
                      }
                      return null;
                    }
                    ),
            
            
                    ThemeHelper().gap(context,0.03),
            
            
            
                     SizedBox(
            width:double.maxFinite,
             child: BlocConsumer<DirectorStaffPaymentBloc,DirectorStaffPaymentStates>(
              builder: (context,state){
                if(state is UpdatingSalary){
                  return  BigButton(context, text: "Update", pressed: () async{
                     }, isLoading: true);
                }else{
                  return  BigButton(context, text: "Update", pressed: () async{
               updateSalary();
                     }, isLoading: false);
                }
              }, listener: (context,state) async{
                if(state is UpdateSalaryError){
                  ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                }else if(state is UpdateSalarySuccess){
                  final paymentBloc = context.read<DirectorStaffPaymentBloc>();
                  await paymentBloc.changeSalary(state.newSalary);
                  setState(() {
                    salary = state.newSalary;
                  });
             
                  ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("Salary updated successfully"));
             
                }
              }),
                     )
              ],
            ),
          ),
        )
        ),
      )
    );
  }
}