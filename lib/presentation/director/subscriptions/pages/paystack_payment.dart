
import 'package:degesh/common/helpers/date_services.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/data/models/organization_transaction.dart';
import 'package:degesh/data/models/subscription.dart';
import 'package:degesh/data/models/subscription_package.dart';
import 'package:degesh/data/models/subscription_payment.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/director/settings/pages/services.dart';
import 'package:degesh/presentation/director/subscriptions/blocs/subscription_bloc.dart';
import 'package:degesh/presentation/director/subscriptions/states/subscription_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pay_with_paystack/pay_with_paystack.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
/*import 'package:flutterwave_standard/core/flutterwave.dart';
import 'package:flutterwave_standard/models/requests/customer.dart';
import 'package:flutterwave_standard/models/requests/customizations.dart';
import 'package:flutterwave_standard/models/responses/charge_response.dart';*/
import 'package:provider/provider.dart';

class PaystackPayment extends StatefulWidget {
  final SubscriptionPackage package;
  const PaystackPayment({super.key,required this.package});

  @override
  State<PaystackPayment> createState() => _PaystackPaymentState(package);
}

class _PaystackPaymentState extends State<PaystackPayment> {
   SubscriptionPackage? package;
   _PaystackPaymentState(this.package);
    String? secretKey;
   String? publicKey;
   String? encrptionKey;
   bool isLoading = false;
   String? paymentAmount;
   String? paymentReference = "TRX-${DateTime.now().millisecondsSinceEpoch.toString()}";
   AppUser? user;
   Organization? organization;


   getPaymentKeys() async{
    var paymentDetails = await FirebaseFirestore.instance.collection("flutterwave").get();
    var dollarRate = await FirebaseFirestore.instance.collection("dollar_rate").get();
    var flutterwaveDetails = paymentDetails.docs[0];
    var dollarDetails = dollarRate.docs[0];
    setState(() {
      secretKey = flutterwaveDetails["secret_key"];
      publicKey = flutterwaveDetails["public_key"];
      encrptionKey = flutterwaveDetails["encryption_key"];
      paymentAmount =(dollarDetails["rate"] * package!.amount).toString();
    });
   }


    


  completePayment(){
       var depositId = DateTime.now().microsecondsSinceEpoch.toString();
                                     SubscriptionPayment subscriptionPayment = SubscriptionPayment(
                                      id: depositId, 
                                      amount: package!.amount, 
                                      date: DateTime.now().millisecondsSinceEpoch, 
                                      organizationId: organization!.id, 
                                      reference: paymentReference!, status: "successful", userId: user!.uid);

                                      OrganizationTransaction transaction = OrganizationTransaction(
                                        id: DateTime.now().millisecondsSinceEpoch.toString(), 
                                        amount: package!.amount, 
                                        created: DateTime.now().millisecondsSinceEpoch, 
                                        day: DateServices().dayOfTheWeek(), 
                                        month: DateServices().monthOfTheYear(), 
                                        organizationId: organization!.id, 
                                        paymentReason: "subscription", 
                                        reciever: "admin", 
                                        recieverImage: "admin", 
                                        recieverName: "admin",
                                         sender: user!.uid, 
                                         time: DateServices().timeOfTheDay(context),
                                          week: DateServices().weekOfTheYear().toString(), 
                                          year: DateServices().year());

                                          Subscription subscription = Subscription(
                                            id: DateTime.now().millisecondsSinceEpoch.toString(), 
                                            currentCount: package!.duration, 
                                            expectedCount:package!.duration, 
                                            organizationId: organization!.id, 
                                            packageId: package!.id, 
                                            packageName: package!.name, 
                                            status: "active");

                final subscriptionBloc = context.read<SubscriptionBloc>();
                subscriptionBloc.subscriptionPayment(organization!, subscription, transaction, subscriptionPayment, package!);
 
  }

  

   @override
   initState(){
    super.initState();
    setState(() {
      user = context.read<AuthBloc>().appUser;
       organization = context.read<DirectorDashboardBloc>().organizationData;
    });
    getPaymentKeys();

   }





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: MediumText(text: package!.name + " Package"),
        centerTitle: true,
      ),

      body:SafeArea(
        child: ListView(
          children: [
            ThemeHelper().gap(context, 0.02),

            Container(
              margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04,vertical: 10.0),
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              decoration: ThemeHelper().containerDecoration3(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(children: [
                    MediumText(text: "Subscription Package Details")
                  ],),

                  ThemeHelper().gap(context, 0.01),
                   MediumText(text: package!.name.toUpperCase()),
                   MediumText(text: "${package!.duration/30} months duration"),
                   Row(
                    children: [
                      Expanded(
                        child: SmallText(text:package!.description),
                      )
                    ],
                   ),

                   ThemeHelper().gap(context,0.03),



                paymentAmount == null ? const SizedBox() :   

                     SizedBox(
                    width:double.maxFinite,
                     child: BlocConsumer<SubscriptionBloc,SubscriptionStates>(
                      builder: (context,state){
                        if(state is ProcessingPayment){
                          return BigButton(context, text: "Pay N${paymentAmount}", pressed: () async{
                     }, isLoading: true);
                        }else{
                          return BigButton(context, text: "Pay N${paymentAmount}", pressed: () async{
                            final uniqueTransRef = "${DateTime.now().millisecondsSinceEpoch}";
PayWithPayStack().now(
    context: context,
    secretKey:dotenv.env["PAYSTACK_SECRET_KEY"]!,
    customerEmail: user!.email,
    reference: uniqueTransRef,
    currency: "NGN",
    amount:  double.parse(paymentAmount!),
    callbackUrl: "https://google.com",
    transactionCompleted: (paymentData) {
   //  print(paymentData.toJson());
    completePayment();
    },
    transactionNotCompleted: (reason) {
      debugPrint("==> Transaction failed reason $reason");
});
                     }, isLoading: false);
                        }
                      }, 
                      listener:(context,state) async{
                        if(state is ProcessPaymentError){
                          ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                        }else if(state is ProcessPaymentSuccess){
                          final directorDashboardBloc = context.read<DirectorDashboardBloc>();
                          await directorDashboardBloc.updateOrganization(state.organization);
                          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => OrganizationServices()), (route) => false);
                        }
                      }),
                   )









                ],
              ),
            )
            ],
        ),
      )
    );
  }
}