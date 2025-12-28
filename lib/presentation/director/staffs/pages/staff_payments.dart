
import 'package:degesh/common/helpers/date_services.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/organization_transaction.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/director/staffs/blocs/director_pay_staff_salary_bloc.dart';
import 'package:degesh/presentation/director/staffs/blocs/director_staff_payment_bloc.dart';
import 'package:degesh/presentation/director/staffs/pages/edit_salary.dart';
import 'package:degesh/presentation/director/staffs/states/director_pay_staff_salary_states.dart';
import 'package:degesh/presentation/director/staffs/states/director_staff_payment_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';


class StaffPayments extends StatefulWidget {
  final String? staffId;
  const StaffPayments({super.key,required this.staffId});

  @override
  State<StaffPayments> createState() => _StaffPaymentsState(staffId);
}

class _StaffPaymentsState extends State<StaffPayments> {
 String? staffId;
 _StaffPaymentsState(this.staffId);




 getUserDetails() async{
  final paymentBloc = context.read<DirectorStaffPaymentBloc>();
  paymentBloc.getStaffPaymentDetails(staffId!,context.read<DirectorDashboardBloc>().organizationData.id);
 }






 Future<void> PaySalary() async{
    return showDialog(context: context, builder: (BuildContext context){
      return Dialog(
        backgroundColor: Color(0xFFFFFFFF),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
        shadowColor: Colors.grey,
        child:BlocBuilder<DirectorStaffPaymentBloc,DirectorStaffPaymentStates>(builder: (context,state){
          if(state is GetStaffPaymentsSuccess){
            return  Container(
          padding:EdgeInsets.symmetric(horizontal: 20,vertical: 20.0),
          height: MediaQuery.of(context).size.height * 0.2,
          child: Column(
            children: [
              Row(
                children: [
                 Expanded(child:Text("Do you want to add ${state.salaryDetails.amount} to ${state.staffUserDetails.name} wallet for his salary?",style:GoogleFonts.nunitoSans(fontWeight:FontWeight.bold)))
                ],
              ),

              const SizedBox(height: 20.0),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap:() async{
                      final authBloc = context.read<AuthBloc>();
                      if(authBloc.appUser.wallet < state.salaryDetails.amount){
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("Director wallet balance not enough to pay salary"));
                      }else{
                         OrganizationTransaction transaction = OrganizationTransaction(
                          id: DateTime.now().millisecondsSinceEpoch.toString(), 
                         amount: state.salaryDetails.amount, 
                         created: DateTime.now().millisecondsSinceEpoch, 
                         day: DateServices().dayOfTheWeek(), 
                         month: DateServices().monthOfTheYear(), 
                         organizationId: context.read<DirectorDashboardBloc>().organizationData.id, 
                         paymentReason: "salary", 
                         reciever: state.salaryDetails.staffId, 
                         recieverImage:context.read<AuthBloc>().appUser.name, 
                         recieverName: state.staffUserDetails.name, 
                         sender: context.read<AuthBloc>().appUser.uid, 
                         time: DateServices().timeOfTheDay(context), 
                         week: DateServices().weekOfTheYear().toString(),
                         year: DateServices().year()
                         );

                         final salaryBloc = context.read<DirectorPayStaffSalaryBloc>();
                         salaryBloc.paySalary(state.salaryDetails, context.read<AuthBloc>().appUser.uid, transaction);
                      }

                      
                     
                    },
                    child:BlocConsumer<DirectorPayStaffSalaryBloc,DirectorPayStaffSalaryStates>(
                      builder:(context,state){
                        if(state is PayingStaffSalary){
                          return Text("Processing...",style:GoogleFonts.nunitoSans(fontWeight:FontWeight.bold,color:Colors.green));
                        }else{
                          return Text("Yes",style:GoogleFonts.nunitoSans(fontWeight:FontWeight.bold,color:Colors.green));
                        }
                      },
                      listener: (context,state) async{
                        if(state is PayStaffSalaryError){
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                        }else if(state is PayStaffSalarySuccess){
                          final authBloc = context.read<AuthBloc>();
                          final staffPaymentBloc = context.read<DirectorStaffPaymentBloc>();
                          await authBloc.updateAuth(state.newDirectorDetails);
                          await staffPaymentBloc.addPayment(state.paidSalary);
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("payment processed successfully"));
                        }
                      },
                      )
                  ),

                   GestureDetector(
                    onTap:(){
                      Navigator.pop(context);
                    },
                    child:const Text("No",style:TextStyle(fontWeight:FontWeight.bold,color:Colors.red))
                  )
                ],
              ),
            ],
          ),
        );
          }else{
            return const SizedBox();
          }
        }),
      );
    });
  }

/*
   Future<void> DeleteStaffSalary() async{
    return showDialog(context: context, builder: (BuildContext context){
      return Dialog(
        backgroundColor: Color(0xFFFFFFFF),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
        shadowColor: Colors.grey,
        child: Container(
          padding:EdgeInsets.symmetric(horizontal: 20,vertical: 20.0),
          height: MediaQuery.of(context).size.height * 0.2,
          child: Column(
            children: [
              Row(
                children: [
                //  Expanded(child:Text("Are you sure you want to delete ${user!["name"]} from the ${provider.organizationName} Salary list?",style:TextStyle(fontWeight:FontWeight.bold)))
                ],
              ),

              const SizedBox(height: 20.0),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap:() async{
                      /*
                       var staffSalaries = await FirebaseFirestore.instance.collection("organization_transactions").where("payment_reason",isEqualTo: "salary").where("organization_id",isEqualTo: provider.organizationId).where("receiver",isEqualTo: staffId).get();
                       if(staffSalaries.size > 0){
                        for(var staffSalary in staffSalaries.docs){
                          await FirebaseFirestore.instance.collection("organization_transactions").doc(staffSalary["transaction_id"]).delete();
                        }
                       }*/

                      // await FirebaseFirestore.instance.collection("staff_salaries").doc(salaryDetails!["salary_id"]).delete();
                      // ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("${user!["name"]} deleted from ${provider.organizationName} salary list"));
                      // Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => const SalaryPayments()),(route) => false);
                      
                    },
                    child:const Text("yes",style:TextStyle(fontWeight:FontWeight.bold,color:Colors.green))
                  ),

                   GestureDetector(
                    onTap:(){
                      Navigator.pop(context);
                    },
                    child:const Text("No",style:TextStyle(fontWeight:FontWeight.bold,color:Colors.red))
                  )
                ],
              ),
            ],
          ),
        ),
      );
    });
  }
  */



 @override
 initState(){
  super.initState();
  getUserDetails();
 }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:BlocBuilder<DirectorStaffPaymentBloc,DirectorStaffPaymentStates>(builder:(context,state){
          if(state is GetStaffPaymentsSuccess){
            return MediumText(text: "${state.staffUserDetails.name.toUpperCase()} Payments");
          }else{
            return const SizedBox();
          }
        }),
        centerTitle: true,
      ),

      body:BlocBuilder<DirectorStaffPaymentBloc,DirectorStaffPaymentStates>(builder:(context,state){
        if(state is GettingStaffPayments){
          return ThemeHelper().pageLoader();
        }else if(state is GetStaffPaymentsError){
          return ErrorPage(message: state.message);
        }else if(state is GetStaffPaymentsSuccess){
          if(state.payments.isEmpty){
            return ErrorPage(message: "staff ha no payment record");
          }else{
            return ListView.builder(
                itemCount:state.payments.length,
                itemBuilder:(context,index){
                  final OrganizationTransaction payment = state.payments[index];
                  return Container(
                    decoration: ThemeHelper().containerDecoration(),
                    padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10),
                    margin:const EdgeInsets.only(top:2.5,bottom:2.5),
                    child:ListTile(
                      leading: CircleAvatar(
                        child: Image(image:AssetImage(AppImages.moneyIcon),width:25.0),
                      ),

                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MediumText(text: "Amount : ${payment.amount}"),
                          // ignore: prefer_interpolation_to_compose_strings
                          MediumText(text: "Date: " + ThemeHelper().convertDate(payment.created)),
                          MediumText(text: "Day : ${payment.day}" ),
                          MediumText(text: "Month : ${payment.month}"),
                          MediumText(text: "Week ${payment.week} of ${payment.year}")
                        ],
                      ),
                    ),
                  );
                }
              );
          }
        }else{
          return const SizedBox();
        }
      }),

        bottomSheet:context.read<AuthBloc>().appUser.usertype != "Organization" ? const SizedBox() : BlocBuilder<DirectorStaffPaymentBloc,DirectorStaffPaymentStates>(
          builder: (context,state){
            if(state is GetStaffPaymentsSuccess){
                 return Container(
          decoration:BoxDecoration(
            color:Color(0xFFFFFFFF),
            borderRadius: BorderRadius.zero,
            boxShadow:  const [
              BoxShadow(
                color:Colors.grey,offset: Offset(0,3),blurRadius: 3
              ),

               BoxShadow(
                color:Colors.grey,offset: Offset(3,0),blurRadius: 3
              )
            ]
          ),
          height:MediaQuery.of(context).size.height * 0.1,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.05,vertical: 15.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap:(){
                    PaySalary();
  
                  },
                  child: Column(
                    children: [
                     Image(image:AssetImage(AppImages.addIcon),width:25.0),
                      const MediumText(text: "Pay Salary"),
                     
                    ],
                  ),
                ),



                  GestureDetector(
                    onTap:(){
                     Navigator.push(context,MaterialPageRoute(builder: (context) => EditSalary(salary: state.salaryDetails)));
                    },
                  child: Column(
                    children: [
                      Image(image:AssetImage(AppImages.editIcon),width:25.0),
                      const MediumText(text: "Edit Salary"),
                     
                    ],
                  ),
                ),


                

              ],
            ),
          ),
        );
            }else {
              return const SizedBox();
            }
          }),
    );
  }
}