import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/page_loader.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/staff_card.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/general/serviceproviders/blocs/service_provider_details_bloc.dart';
import 'package:degesh/presentation/general/serviceproviders/blocs/service_provider_rating_bloc.dart';
import 'package:degesh/presentation/general/serviceproviders/states/service_provider_details_states.dart';
import 'package:degesh/presentation/general/serviceproviders/states/service_provider_rating_states.dart';
import 'package:degesh/presentation/user/booking/pages/booking_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';

class Hospital extends StatefulWidget {
  final Organization hospital;
  const Hospital({super.key,required this.hospital});

  @override
  State<Hospital> createState() => _HospitalState(hospital);
}

class _HospitalState extends State<Hospital> {
 Organization? hospital;
 _HospitalState(this.hospital);
List ratings = [1,2,3,4,5];
int rating = 0;
bool isLoading = false;





 showRatingModal() async{
  await showModalBottomSheet(
    isDismissible: true,
    isScrollControlled: true,
    context: context, builder: (BuildContext context){
    return StatefulBuilder(builder: (BuildContext context,setstate){
      return Container(
        height: MediaQuery.of(context).size.height * 0.25,
        padding:EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04,vertical: 10.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color:Constants().primaryBackground
                  ),
                  width:50.0,
                  height:5.0
                )
              ],
            ),
      
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MediumText(text:"Rate ${hospital!.name}")
              ],
            ),
      
            const SizedBox(
              height:10.0,
            ),
      
            Text("You must have completed a booking session with service provider to rate them",textAlign: TextAlign.center,style:TextStyle(fontSize:12.0,fontWeight: FontWeight.w400,fontFamily: "Poppins")),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: ratings.map((data){
                return IconButton(
                  icon:data == rating ? Icon(Icons.star,color:Colors.orange) : Icon(Icons.star_outline),
                  onPressed: (){
                    if(rating != data){
                      setstate((){
                        rating = data;
                      });
                    }
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 20.0),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
               BlocConsumer<ServiceProviderRatingBloc,ServiceProviderRatingStates>(
                builder:(context,state){
                  if(state is RatingServiceProvider){
                    return  Container(
                      padding:EdgeInsets.symmetric(horizontal: 20.0,vertical: 10.0),
                      decoration: BoxDecoration(
                        color:Constants().primaryBackground,
                        borderRadius:BorderRadius.circular(6.0)
                      ),
                      child:ThemeHelper().buttonLoader(),
                    );
                  }else{
                 return  GestureDetector(
                  onTap: () async{
                  final authBloc = context.read<AuthBloc>();
                  final serviceProviderRatingBloc = context.read<ServiceProviderRatingBloc>();
                  serviceProviderRatingBloc.rateServiceProvider(hospital!, authBloc.appUser.uid, rating);
                  },
                  child: Container(
                    padding:EdgeInsets.symmetric(horizontal: 20.0,vertical: 10.0),
                    decoration: BoxDecoration(
                      color:Constants().primaryBackground,
                      borderRadius:BorderRadius.circular(6.0)
                    ),
                    child:isLoading == true ? ThemeHelper().buttonLoader(): Text("Save",textAlign: TextAlign.center,style:TextStyle(fontFamily: Constants().font,color:Color(0xFFFFFFFF),fontWeight: FontWeight.w600)),
                  ),
                );
                  }
                }, 
                listener: (context,state){
                  if(state is RateProviderError){
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.message));
                  }else if(state is RateProviderSuccess){
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage(state.successMessage));
                  }
                })
                ],
            )

          ],
        ),
      );
    },
      
    );
  });
 }


    @override
    void initState() {
    super.initState();
    final serviceProviderDetailsBloc = context.read<ServiceProviderDetailsBloc>();
    serviceProviderDetailsBloc.getServiceProviderDetails(hospital!);

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: MediumText(text: hospital!.name.toUpperCase()),
        centerTitle: true,
        actions: [
         BlocBuilder<ServiceProviderDetailsBloc,ServiceProviderDetailsStates>(builder: (context,state){
          if(state is GettingServiceProviderDetails){
            return const SizedBox();
          }else if(state is GetServiceProviderDetailsSuccess){
            return  GestureDetector(
            onTap: (){
              showRatingModal();
            },
            child: Container(
              margin: EdgeInsets.only(right:10.0),
              child: Row(children: [Text("Rate",style:TextStyle(color:Color(0xFFFFFFFF))), Icon(Icons.star,color:Colors.orange,size:18.0)],),
            ),
           );
          }else{
            return const SizedBox();
          }
         })
        ],
      ),

      body:BlocBuilder<ServiceProviderDetailsBloc,ServiceProviderDetailsStates>(builder:(context,state){
        if(state is GettingServiceProviderDetails){
          return PageLoader();
        }else if(state is GetServiceProviderDetailsError){
          return ErrorPage(message: state.message);
        }else if(state is GetServiceProviderDetailsSuccess){
          return SafeArea(
        child: ListView(
          children: [
            Stack(
              children: [
               
                CachedNetworkImage(
                  imageUrl: hospital!.logo,
                  imageBuilder: (context,logo){
                    return Container(
                    height: MediaQuery.of(context).size.height * 0.4,
                    decoration: BoxDecoration(
                      image:DecorationImage(image : logo,fit:BoxFit.cover)
                    ),
                  );
                  },
                ),

                 Container(

                  margin: EdgeInsets.only(top:MediaQuery.of(context).size.height * 0.3,left: MediaQuery.of(context).size.width * 0.05,right: MediaQuery.of(context).size.width * 0.05),
                  decoration: ThemeHelper().containerDecoration2(),
                  padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MediumText(text: "${hospital!.name}")
                        ],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MediumText(text: "${hospital!.specialization}")
                        ],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MediumText(text: "${hospital!.address}, ${hospital!.city}")
                        ],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MediumText(text: "${hospital!.country}")
                        ],
                      ),

                      const SizedBox(height:20.0),


                      ListTile(
                        leading: Container(
                          width:MediaQuery.of(context).size.width *0.2,
                           child: CachedNetworkImage(imageUrl: state.director.image,
                           imageBuilder: (context,directorImage){
                            return CircleAvatar(
                              radius:30.0,
                              backgroundImage: directorImage,
                            );
                           },
                           ),
                        ),
                        title: MediumText(text: "${state.director.title} ${state.director.name.toUpperCase()}"),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const MediumText(text: "Director"),
                            MediumText(text: state.director.phone),
                            SmallText(text: state.director.email),
                             Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap:() async{
                              await FlutterPhoneDirectCaller.callNumber(state.director.phone);
                            },
                            child: Container(
                              padding: ThemeHelper().widgetPadding(horizontal: 5.0, vertical: 5.0),
                              decoration:BoxDecoration(
                                borderRadius:BorderRadius.circular(10.0),
                                color:Colors.purple,
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.call,color:Color(0xFFFFFFFF)),
                                  //SizedBox(width:10.0),
                                  //LightText(text: 'Call')
                                ],
                              ),
                            ),
                          ),
                      
                          const SizedBox(width:30.0),
                      
                           GestureDetector(
                            onTap: (){
                              Map<String,dynamic>  directorStaff = {
                                 "name" : state.director.name,
                                       "phone" : state.director.phone,
                                    "image" : state.director.image,
                                    "specialization" : "director",
                                    "city" : state.director.city,
                                    "state" : state.director.state,
                                    "country" : state.director.country,
                                    "rating" : 0,
                                    "about" : "",
                                    "reviews" : 0,
                                    "level" : 0,
                                    "organization_id":hospital!.id,
                                    "staff_id" : state.director.uid
                              };
                             // Navigator.push(context,MaterialPageRoute(builder:(context) => PersonnelChat(staff: directorStaff)));
                            },
                            child: Container(
                              padding: ThemeHelper().widgetPadding(horizontal: 5.0, vertical: 5.0),
                              decoration:BoxDecoration(
                                borderRadius:BorderRadius.circular(10.0),
                                color:Constants().primaryBackground,
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.message,color:Color(0xFFFFFFFF)),
                                  //SizedBox(width:10.0),
                                  //LightText(text: 'Message')
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(width:30.0),

                          context.read<AuthBloc>().appUser.usertype == "Personal User" ?  GestureDetector(
                            onTap: (){
                              Navigator.push(context,MaterialPageRoute(builder:(context) => UserBookingDetails(provider: hospital!)));
                            },
                            child: Container(
                              padding: ThemeHelper().widgetPadding(horizontal: 5.0, vertical: 5.0),
                              decoration:BoxDecoration(
                                borderRadius:BorderRadius.circular(10.0),
                                color:Colors.blue,
                              ),
                              child: Row(
                                children: [
                                 Image(image:AssetImage(AppImages.bookingIcon),width:25.0)
                                  //SizedBox(width:10.0),
                                  //LightText(text: 'Message')
                                ],
                              ),
                            ),
                          ) : const SizedBox(),
                      
                          const SizedBox(width:30.0),
                           
                        ],
                      )
                            
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

        ThemeHelper().gap(context,0.005),
        state.staffs.isEmpty ? const SizedBox() :    Container(
              decoration: ThemeHelper().containerDecoration(),
              padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 15.0),
              child: const MediumText(text: "Professionals"),
            ),


             Column(
            children: state.staffs.map((data){
              
              return StaffCard(staff: data,staffUser: context.read<ServiceProviderDetailsBloc>().users[state.staffs.indexOf(data)],);
            }).toList(),
          )

          ],
        ),
      );
        }else{
          return const SizedBox();
        }
      })
    );
  }
}