import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/date_services.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/button.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/user_mediumname.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/user/booking/pages/place_booking_details.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
/*import 'package:flutterwave_standard/core/flutterwave.dart';
import 'package:flutterwave_standard/models/requests/customer.dart';
import 'package:flutterwave_standard/models/requests/customizations.dart';
import 'package:flutterwave_standard/models/responses/charge_response.dart';*/
import 'package:provider/provider.dart';
import "package:http/http.dart" as http;

class BookingActivationNotification extends StatefulWidget {
  final String bookingId;
  final String notificationId;
  const BookingActivationNotification({super.key,required this.bookingId,required this.notificationId});

  @override
  State<BookingActivationNotification> createState() => _BookingActivationNotificationState(bookingId,notificationId);
}

class _BookingActivationNotificationState extends State<BookingActivationNotification> {
  String? bookingId;
  String? notificationId;
  _BookingActivationNotificationState(this.bookingId,this.notificationId);
  CollectionReference bookings = FirebaseFirestore.instance.collection("bookings");
  bool isLoading = false;
   String? paymentReference;
   bool loadPage = false;
    String? secretKey;
   String? publicKey;
   String? encrptionKey;
   String? paymentAmount;
   String? Reference = "TRX-${DateTime.now().millisecondsSinceEpoch.toString()}";
   int? dollarRate;
  

   getPaymentKeys() async{
    var paymentDetails = await FirebaseFirestore.instance.collection("flutterwave").get();
    var dollarRate = await FirebaseFirestore.instance.collection("dollar_rate").get();
    var flutterwaveDetails = paymentDetails.docs[0];
    var dollarDetails = dollarRate.docs[0];
    setState(() {
      secretKey = flutterwaveDetails["secret_key"];
      publicKey = flutterwaveDetails["public_key"];
      encrptionKey = flutterwaveDetails["encryption_key"];
      dollarRate = dollarDetails["rate"];
      loadPage = true;
    });
   }


/*
    _handlePayment(DocumentSnapshot booking) async {
      setState(() {
      isLoading = true;
    });
    final Customer customer = Customer(
        name: provider.name,
        phoneNumber: provider.phone,
        email: provider.email);
    final Flutterwave flutterwave = Flutterwave(
        context: context,
        publicKey: publicKey!,
        currency: "NGN",
        txRef: paymentReference!,
        amount: (booking["amount"] * dollarRate).toString(),
        redirectUrl: 'YOUR_REDIRECT_URL',
        customer: customer,
        paymentOptions: "card",
        customization: Customization(title: "Degesh Booking Payment"),
        isTestMode: true,
        );
    final ChargeResponse response = await flutterwave.charge();
    if (response.success == true) {
        try{


                                 //updating the organization wallet
                                 var organization = await FirebaseFirestore.instance.collection("organizations").doc(booking["organization_id"]).get();
                                 var director = await FirebaseFirestore.instance.collection("users").doc(organization["director_id"]).get();
                                 var newDirectorWallet = director["wallet"] + booking["amount"];
                                 await FirebaseFirestore.instance.collection("users").doc(director["uid"]).update({
                                  "wallet" : newDirectorWallet
                                 });

                           var transactionId = DateTime.now().millisecondsSinceEpoch.toString();
                         await FirebaseFirestore.instance.collection("organization_transactions").doc(transactionId).set({
                          "organization_id" : booking["organization_id"],
                          "transaction_id" : transactionId,
                          "created" : DateTime.now().millisecondsSinceEpoch,
                          "payment_reason" : "booking",
                          "admin_share" : 0,
                          "amount" : booking["amount"],
                          "sender" : provider.userId,
                          "receiver" : director["uid"],
                          "time" : DateServices().timeOfTheDay(context),
                          "day" : DateServices().dayOfTheWeek(),
                          "week" : DateServices().weekOfTheYear(),
                          "month" : DateServices().monthOfTheYear(),
                          "year" : DateServices().year()
                         });

                          //updating booking status
                           await FirebaseFirestore.instance.collection("bookings").doc(booking["booking_id"]).update({
                            "status" : "active"
                           });


                           //updating notification status
                           await FirebaseFirestore.instance.collection("user_notifications").doc(notificationId).update({
                            "status" : "viewed"
                           });

                           var staffNotificationId = DateTime.now().millisecondsSinceEpoch.toString();
                           await FirebaseFirestore.instance.collection('staff_notifications').doc(staffNotificationId).set({
                            "staff_id" : booking["staff_id"],
                            "notification_type" : "booking_activation",
                            "notification_id" : staffNotificationId,
                            "message" : "${provider.name} has activated his booking package, please check details",
                            "booking_id" : booking["booking_id"],
                            "status" : "pending"
                           });


                  var depositId = DateTime.now().millisecondsSinceEpoch.toString();
                 await FirebaseFirestore.instance.collection("deposits").doc(depositId).set({
                  "deposit_id": depositId,
                  "user_id" : provider.userId,
                  "amount" : booking["amount"],
                  "reference" : paymentReference,
                  "date" : DateTime.now().millisecondsSinceEpoch,
                  "status" : "successful",
                 });


                             setState(() {
                               isLoading = false;
                             });

                              ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("You have successfully activated your booking,health personnel will contact you ver soon"));
                              Navigator.push(context,MaterialPageRoute(builder:(context) => PlacedBookingDetails(booking: booking)));



        }catch(e){
          print(e.toString());
        }
                                   
                                
    } else {
      setState(() {
        isLoading = false;
      });
     ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("Payment could not be processed, please try again later"));
    }
  }*/

  


   Future generatePaymentIntent(double amount) async{
   final url = Uri.parse("https://api.stripe.com/v1/payment_intents");
   final secretKey = dotenv.env["STRIPE_SECRET_KEY"]!;
   final body = {
    'amount' : (amount * 100).toString(),
    'currency' : 'usd',
    'automatic_payment_methods[enabled]' : 'true',
    'description' : 'wallet deposit',
    'shipping[name]' : context.read<AuthBloc>().appUser.name,
    'shipping[address][line1]' : context.read<AuthBloc>().appUser.address,
    'shipping[address][city]' : context.read<AuthBloc>().appUser.city,
    'shipping[address][country]' : context.read<AuthBloc>().appUser.country,
    'shipping[address][state]' : context.read<AuthBloc>().appUser.state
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


Future<void> initPaymentSheet(double amount) async {
  if(isLoading != true){
    setState((){
      isLoading = true;
    });

      try {
      // 1. create payment intent on the server
      final data = await generatePaymentIntent(amount);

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
}

 



 @override
 initState(){
  super.initState();
  getPaymentKeys();
 }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: const MediumText(text: "Booking Details"),
        centerTitle: true,
      ),

      body:loadPage == false ? ThemeHelper().pageLoader() : StreamBuilder(
        stream:bookings.where("booking_id",isEqualTo: bookingId!).snapshots(),
        builder:(context,AsyncSnapshot<QuerySnapshot> bookingStream){
          if(bookingStream.hasData){
            if(bookingStream.data!.docs.isNotEmpty){
              final DocumentSnapshot booking = bookingStream.data!.docs[0];
               return ListView(
                children: [
                  Container(
                    margin:const EdgeInsets.only(top:10.0,bottom: 10.0),
                    decoration:ThemeHelper().containerDecoration(),
                    padding:ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                    child:Column(
                      children: [
                      const  Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            MediumText(text: "Health Personnel")
                          ],
                        ),


                        StreamBuilder(
                  stream:FirebaseFirestore.instance.collection("users").where("uid",isEqualTo: booking["staff_id"]).snapshots(),
                  builder:(context,AsyncSnapshot<QuerySnapshot>userStream){
                    if(userStream.hasData){
                      final DocumentSnapshot staff = userStream.data!.docs[0];
                      return  CachedNetworkImage(
                          imageUrl: staff["image"],
                          imageBuilder: (context,staffImage){
                            return Container(
                              decoration:BoxDecoration(
                                shape:BoxShape.circle,
                                border: Border.all(color:Constants().primaryBackground,width:2.0)
                              ),
                              child: CircleAvatar(
                                radius:80.0,
                                backgroundImage: staffImage,
                              ),
                            );
                          },
                          );
                    }else{
                      return const SizedBox();
                    }
                  }
                 )





                        ,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            UserMediumName(id: booking["staff_id"])
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SmallText(text: booking["specialization"].toUpperCase())
                          ],
                        )


                      ],
                    ),
                  ),

                  Container(
                    margin: const EdgeInsets.only(bottom: 10.0),
                    decoration: ThemeHelper().containerDecoration(),
                    padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const MediumText(text: "Description"),
                        SmallText(text: booking["description"])
                      ],
                    ),
                  ),

                     Container(
                    margin: const EdgeInsets.only(bottom: 10.0),
                    decoration: ThemeHelper().containerDecoration(),
                    padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const MediumText(text: "Symptoms"),
                        SmallText(text: booking["symptoms"])
                      ],
                    ),
                  ),

                     Container(
                    margin: const EdgeInsets.only(bottom: 10.0),
                    decoration: ThemeHelper().containerDecoration(),
                    padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const MediumText(text: "Booking Fee"),
                    context.read<AuthBloc>().appUser.country == "Nigeria" ? SmallText(text:  "${booking["amount"] * dollarRate}") :    SmallText(text:  "${booking["amount"]}"),
                    context.read<AuthBloc>().appUser.country == "Nigeria" ? SmallText(text: "To make payment, you will deposit a sum of ${booking["amount"] * dollarRate}") :    SmallText(text: "To make payment, you will deposit a sum of ${booking["amount"]}"),
                        booking["status"] != "pending" ? const SizedBox() : 
                        const SizedBox(height:20.0),
                        SizedBox(
                          width:MediaQuery.of(context).size.width * 0.5,
                          child: BigButton(context, text: "Pay", pressed: ()async{
                            //payment
                            if(context.read<AuthBloc>().appUser.country == "Nigeria"){
                            //  _handlePayment(booking);
                            }else{
                               if(isLoading == true){
                                return;
                               }else{
                                setState(() {
                                  isLoading = true;
                                });
                                await initPaymentSheet(booking["amount"]);
                 try{
                  await Stripe.instance.presentPaymentSheet();
                 var depositId = DateTime.now().millisecondsSinceEpoch.toString();
                 await FirebaseFirestore.instance.collection("deposits").doc(depositId).set({
                  "deposit_id": depositId,
                  "user_id" : context.read<AuthBloc>().appUser.uid,
                  "amount" : booking["amount"],
                  "reference" : paymentReference,
                  "date" : DateTime.now().millisecondsSinceEpoch,
                  "status" : "successful",
                 });


                 
                                 //updating the organization wallet
                                 var organization = await FirebaseFirestore.instance.collection("organizations").doc(booking["organization_id"]).get();
                                 var director = await FirebaseFirestore.instance.collection("users").doc(organization["director_id"]).get();
                                 var newDirectorWallet = director["wallet"] + booking["amount"];
                                 await FirebaseFirestore.instance.collection("users").doc(director["uid"]).update({
                                  "wallet" : newDirectorWallet
                                 });

                           var transactionId = DateTime.now().millisecondsSinceEpoch.toString();
                         await FirebaseFirestore.instance.collection("organization_transactions").doc(transactionId).set({
                          "organization_id" : booking["organization_id"],
                          "transaction_id" : transactionId,
                          "created" : DateTime.now().millisecondsSinceEpoch,
                          "payment_reason" : "booking",
                          "admin_share" : 0,
                          "amount" : booking["amount"],
                          "sender" : context.read<AuthBloc>().appUser.uid,
                          "receiver" : director["uid"],
                          "time" : DateServices().timeOfTheDay(context),
                          "day" : DateServices().dayOfTheWeek(),
                          "week" : DateServices().weekOfTheYear(),
                          "month" : DateServices().monthOfTheYear(),
                          "year" : DateServices().year()
                         });

                          //updating booking status
                           await FirebaseFirestore.instance.collection("bookings").doc(booking["booking_id"]).update({
                            "status" : "active"
                           });


                           //updating notification status
                           await FirebaseFirestore.instance.collection("user_notifications").doc(notificationId).update({
                            "status" : "viewed"
                           });

                           var staffNotificationId = DateTime.now().millisecondsSinceEpoch.toString();
                           await FirebaseFirestore.instance.collection('staff_notifications').doc(staffNotificationId).set({
                            "staff_id" : booking["staff_id"],
                            "notification_type" : "booking_activation",
                            "notification_id" : staffNotificationId,
                            "message" : "${context.read<AuthBloc>().appUser.name} has activated his booking package, please check details",
                            "booking_id" : booking["booking_id"],
                            "status" : "pending"
                           });


                             setState(() {
                               isLoading = false;
                             });

                              ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("You have successfully activated your booking,health personnel will contact you ver soon"));

                             // Navigator.push(context,MaterialPageRoute(builder:(context) => PlacedBookingDetails(booking: booking)));
                 
                 }catch(e){
                  ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("$e"));
                 }
                               }
                            }
                            //payment

                          }, isLoading: isLoading),
                        ),

                        ThemeHelper().gap(context, 0.04),
                       
                      ],
                    ),
                  )
                ],
               );
            }else{
              return Container(
                margin:EdgeInsets.only(top:MediaQuery.of(context).size.height * 0.4),
                child: const Center(
                  child: MediumText(text: "No booking data"),
                ),
              );
            }
          }else{
            return const SizedBox();
          }
        }
      )
    );
  }
}