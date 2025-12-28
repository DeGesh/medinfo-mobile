
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/subscription_package.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/director/subscriptions/blocs/subscription_bloc.dart';
import 'package:degesh/presentation/director/subscriptions/pages/paystack_payment.dart';
import 'package:degesh/presentation/director/subscriptions/pages/subscription_payment_methods.dart';
import 'package:degesh/presentation/director/subscriptions/states/subscription_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class Subscriptions extends StatefulWidget {
  const Subscriptions({super.key});

  @override
  State<Subscriptions> createState() => _SubscriptionsState();
}

class _SubscriptionsState extends State<Subscriptions> {

  
  @override
  void initState() {
    super.initState();
    context.read<SubscriptionBloc>().getSubscriptionPackages();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: const MediumText(text: "Subscription Packages"),
        centerTitle: true,
      ),

      body:SafeArea(
        child: ListView(
          children: [
            ThemeHelper().gap(context,0.004),
            Container(
              decoration: ThemeHelper().containerDecoration(),
              padding:ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
              child: const Row(
                children: [
                  Expanded(
                    child: SmallText(text: "Please select a subscription package below"),
                  )
                ],
              ),
            ),

            ThemeHelper().gap(context,0.004),
            Container(
              height: MediaQuery.of(context).size.height * 0.7,
              child: Column(
                children: [
                  Flexible(
                    child: BlocBuilder<SubscriptionBloc,SubscriptionStates>(
                      builder:(context,state){
                        if(state is GettingSubscriptionPackages){
                          return ThemeHelper().pageLoader();
                        }else if(state is GetSubscriptionPackagesError){
                          return ErrorPage(message: state.message);
                        }else if(state is GetSubscriptionPackagesSuccess){
                             return SingleChildScrollView(
                              physics: const ScrollPhysics(),
                              child: ListView.builder(
                                shrinkWrap: true,
                                itemCount: state.subscriptionPackages.length,
                                itemBuilder:(context,index){
                                  final SubscriptionPackage package = state.subscriptionPackages[index];
                                  return GestureDetector(
                                    onTap:(){
                                      if(context.read<AuthBloc>().appUser.country == "Nigeria"){
                                       Navigator.push(context,MaterialPageRoute(builder:(context) => PaystackPayment(package: package)));
                                      }else{
                                      Navigator.push(context,MaterialPageRoute(builder:(context) => SubscriptionPaymentMethods(package: package)));
                                      }
                                    },
                                    child: Container(
                                      margin:const EdgeInsets.only(bottom:3.0),
                                      decoration: ThemeHelper().containerDecoration(),
                                      padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                                      child: ListTile(
                                        leading: const CircleAvatar(
                                          child: Icon(Icons.gif_box),
                                        ),

                                        title: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            MediumText(text: package.name),
                                            MediumText(text: "${package.duration/30} Months")
                                          ],
                                        ),
                                        subtitle: Row(
                                          children: [
                                            Expanded(child: SmallText(text: package.description),)
                                          ],
                                        ),

                                        trailing: MediumText(text: "\$${package.amount}"),
                                      ),
                                    ),
                                  );
                                }
                              ),
                            );
                        }else{
                          return const SizedBox();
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