
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/page_loader.dart';
import 'package:degesh/common/widgets/providers_card.dart';
import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/user/booking/blocs/user_booking_bloc.dart';
import 'package:degesh/presentation/user/booking/pages/search_providers.dart';
import 'package:degesh/presentation/user/booking/states/user_booking_states.dart';
import 'package:degesh/presentation/user/dashboard/components/user_menu.dart';
import 'package:degesh/presentation/user/serviceproviders/blocs/user_service_provider_bloc.dart';
import 'package:degesh/presentation/user/serviceproviders/states/user_service_provider_states.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserServiceProviders extends StatefulWidget {
  const UserServiceProviders({super.key});

  @override
  State<UserServiceProviders> createState() => _UserServiceProvidersState();
}

class _UserServiceProvidersState extends State<UserServiceProviders> {
 List<Organization> providers = [];
 AppUser? user;



 @override
 void initState() {
    super.initState();
    setState(() {
      user = context.read<AuthBloc>().appUser;
    });

    final userServiceProviderBloc = context.read<UserServiceProviderBloc>();
    userServiceProviderBloc.getProviders();

    
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: const MediumText(text: "Health care providers"),
        actions: [
          IconButton(onPressed: (){
           Navigator.push(context,MaterialPageRoute(builder: (context) => SearchProviders(providers: providers)));
          }, icon: Icon(Icons.search,size:24))
        ],
      ),

      drawer: UserMenu(hiddenRoute: "hospitals"),

      body:SafeArea(
        child: BlocConsumer<UserServiceProviderBloc,UserServiceProviderStates>(
          builder: (context,state){
            if(state is GettingProviders){
              return PageLoader();
            }else if(state is GetServiceProvidersError){
              return ErrorPage(message: state.message);
            }else if(state is GetServiceProvidersSuccess){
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
            if(state is GetServiceProvidersSuccess){
              setState(() {
                providers = state.providers;
              });
            }
          }),
      )
      
   
    );
    
  }
}