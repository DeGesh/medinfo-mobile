import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/page_loader.dart';
import 'package:degesh/common/widgets/providers_card.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/user/booking/blocs/user_booking_bloc.dart';
import 'package:degesh/presentation/user/booking/pages/search_providers.dart';
import 'package:degesh/presentation/user/booking/states/user_booking_states.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StartBooking extends StatefulWidget {
  const StartBooking({super.key});

  @override
  State<StartBooking> createState() => _StartBookingState();
}

class _StartBookingState extends State<StartBooking> {
 List<Organization> providers = [];
 AppUser? user;



 @override
 void initState() {
    super.initState();
    setState(() {
      user = context.read<AuthBloc>().appUser;
    });

    final userBookingBloc = context.read<UserBookingBloc>();
    userBookingBloc.getProviders(user!.country);

    
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: const MediumText(text: "Book a health care provider"),
        actions: [
          IconButton(onPressed: (){
           Navigator.push(context,MaterialPageRoute(builder: (context) => SearchProviders(providers: providers)));
          }, icon: Icon(Icons.search,size:24))
        ],
      ),

      body:SafeArea(
        child: BlocConsumer<UserBookingBloc,UserBookingStates>(
          builder: (context,state){
            if(state is GettingProviders){
              return PageLoader();
            }else if(state is GetProvidersError){
              return ErrorPage(message: state.message);
            }else if(state is GetProvidersSuccess){
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.03),
                child: ListView.builder(
                  itemCount: state.providers.length,
                  itemBuilder: (context,index){
                   final Organization provider = state.providers[index];
                   return ProvidersCard(provider: provider);
                }),
              );
            }else{
              return const SizedBox();
            }
          }, 
          listener: (context,state){
            if(state is GetProvidersSuccess){
              setState(() {
                providers = state.providers;
              });
            }
          }),
      )
      
   
    );
    
  }
}