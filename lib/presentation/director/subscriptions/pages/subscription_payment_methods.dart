import 'dart:convert';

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
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import "package:http/http.dart" as http;

class SubscriptionPaymentMethods extends StatefulWidget {
  final SubscriptionPackage package;
  const SubscriptionPaymentMethods({super.key,required this.package});

  @override
  State<SubscriptionPaymentMethods> createState() => _SubscriptionPaymentMethodsState(package);
}

class _SubscriptionPaymentMethodsState extends State<SubscriptionPaymentMethods> {
 SubscriptionPackage? package;
 _SubscriptionPaymentMethodsState(this.package);
  String? paymentReference;
  AppUser? user;
  Organization? organization;


   Future generatePaymentIntent() async{
   final url = Uri.parse("https://api.stripe.com/v1/payment_intents");
   final secretKey = dotenv.env["STRIPE_SECRET_KEY"]!;
   final body = {
    'amount' : (package!.amount * 100).toString(),
    'currency' : 'usd',
    'automatic_payment_methods[enabled]' : 'true',
    'description' : 'wallet deposit',
    'shipping[name]' : user!.name,
    'shipping[address][line1]' : user!.address,
    'shipping[address][city]' : user!.city,
    'shipping[address][country]' : user!.country,
    'shipping[address][state]' : user!.state
   };

   final response = await http.post(url,headers: {
    "Authorization" : "Bearer $secretKey",
    "Content-Type" :  "application/x-www-form-urlencoded"
   },
   body:body
   );

   if(response.statusCode == 200){
    var json = jsonDecode(response.body);
     setState(() {
       paymentReference = json["id"];
     });
    return json;
   }else{
    print("Error in calling payment intenet");
   }
 }


Future<void> initPaymentSheet() async {


      try {
      // 1. create payment intent on the server
      final data = await generatePaymentIntent();

      // 2. initialize the payment sheet
     await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          // Set to true for custom flow or keep it false 
          customFlow: false,
          // Main params
          merchantDisplayName: 'DeGesh',
          paymentIntentClientSecret: data['client_secret'],
          //setupIntentClientSecret: data['setupIntent'],
          // Customer keys
          customerEphemeralKeySecret: data['ephemeralKey'],
          customerId: data['id'],
          // Extra options
          /*
          applePay: const PaymentSheetApplePay(
            merchantCountryCode: 'US',
          ),
          googlePay: const PaymentSheetGooglePay(
            merchantCountryCode: 'US',
            testEnv: true,
          ),*/
          style: ThemeMode.dark,
        ),
      );
      /*
      setState(() {
        _ready = true;
      });*/

    // 2. present the payment sheet
     // await Stripe.instance.presentPaymentSheet();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
      
    }


  }



  processPayment() {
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
 void initState() {
    super.initState();
    setState(() {
      user = context.read<AuthBloc>().appUser;
      organization = context.read<DirectorDashboardBloc>().organizationData;
    });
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

                   SizedBox(
                    width:double.maxFinite,
                     child: BlocConsumer<SubscriptionBloc,SubscriptionStates>(
                      builder: (context,state){
                        if(state is ProcessingPayment){
                          return BigButton(context, text: "Pay \$${package!.amount}", pressed: () async{
                     }, isLoading: true);
                        }else{
                          return BigButton(context, text: "Pay \$${package!.amount}", pressed: () async{
                       await initPaymentSheet();
                       try{
                        await Stripe.instance.presentPaymentSheet();
                       }catch(e){
                          throw Exception(e.toString());
                       }
                        processPayment();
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