import 'package:cached_network_image/cached_network_image.dart';
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/common/widgets/error_page.dart';
import 'package:degesh/common/widgets/mediumtext.dart';
import 'package:degesh/common/widgets/smalltext.dart';
import 'package:degesh/common/widgets/user_circular_image.dart';
import 'package:degesh/data/models/booking.dart';
import 'package:degesh/presentation/user/booking/blocs/booking_card_bloc.dart';
import 'package:degesh/presentation/user/booking/pages/place_booking_details.dart';
import 'package:degesh/presentation/user/booking/states/booking_card_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class BookingCard extends StatefulWidget {
  final Booking booking;
  const BookingCard({super.key,required this.booking});

  @override
  State<BookingCard> createState() => _BookingCardState(booking);
}

class _BookingCardState extends State<BookingCard> {
  Booking? booking;
  _BookingCardState(this.booking);

  @override
  void initState() {
   super.initState();
   final bookingCardBloc = context.read<BookingCardBloc>();
   bookingCardBloc.getBookingCardDetails(booking!);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookingCardBloc,BookingCardStates>(
      builder: (context,state){
        if(state is GettingBookingCardDetails){
          return const SizedBox();
        }else if(state is GetBookingCardDetailsError){
          return ErrorPage(message: state.message);
        }else if(state is GetBookingCardDetailsSuccess){
           return GestureDetector(
                          onTap:(){
                        Navigator.push(context,MaterialPageRoute(builder:(context) => PlacedBookingDetails(booking: booking!,provider: state.provider,user: state.user,staff: state.staffDetails,staffUserDetails: state.staffUserDetails)));
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 5.0),
                            decoration:ThemeHelper().containerDecoration2(),
                            padding: ThemeHelper().widgetPadding(horizontal: 15.0, vertical: 10.0),
                            child: ListTile(
                              leading: SizedBox(
                                width:MediaQuery.of(context).size.width * 0.3,
                                child: state.staffUserDetails.image == "no image" ?   CachedNetworkImage(
                                  imageUrl: state.provider.logo,
                                  imageBuilder: (context,userImage){
                                    return CircleAvatar(
                                      radius:30.0,
                                      backgroundImage: userImage,
                                    );
                                  },
                                  ) :  UserCircularImage(id: booking!.staffId)),
                              title:state.staffUserDetails.name == "" ? MediumText(text:"${state.provider.name}" ) : MediumText(text:"${state.staffUserDetails.title} ${state.staffUserDetails.name}" ) ,
                              subtitle: Column(
                                children: [
                                  Row(
                                    children: [
                                     booking!.specialization == "" ?   SmallText(text: state.provider.specialization) :  SmallText(text: booking!.specialization)
                                    ],
                                  ),
          
                                  booking!.status == "pending" ? Row(
                                    children: [
                                      const SmallText(text: "status"),
                                      const SizedBox(width:10.0),
                                      Text("Pending",style:TextStyle(fontFamily: Constants().font,color:Colors.red,fontWeight:FontWeight.bold,fontSize:11.0))
                                    ],
                                  ) : Row(
                                    children: [
                                             const SmallText(text: "status"),
                                      const SizedBox(width:10.0),
                                      Text(booking!.status,style:TextStyle(fontFamily: Constants().font,color:Colors.green,fontWeight:FontWeight.bold))
                                    ],
                                  ),

                                  Row(
                                    children: [
                                      MediumText(text: booking!.date),
                                    ],
                                  )
                                ],
                              ),
                              //trailing: booking["created"] == null ? MediumText(text: DateTime.now().toString()) : MediumText(text: DateTime.fromMillisecondsSinceEpoch(booking["created"] * 1000).toString()),
                            ),
                          ),
                        );
        }else{
          return const SizedBox();
        }
      }
      );
  }
}