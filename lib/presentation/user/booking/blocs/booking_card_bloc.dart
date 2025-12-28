import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/booking.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/presentation/user/booking/states/booking_card_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookingCardBloc extends Cubit<BookingCardStates>{
  final AppUserRepo appUserRepo;
  final BookingRepo bookingRepo;
  BookingCardBloc({required this.appUserRepo,required this.bookingRepo}) : super(BookingCardInitial());


  void getBookingCardDetails(Booking booking) async{
    try{
      emit(GettingBookingCardDetails());
       AppUser? staffUserDetails;
       Staff? staffDetails;
      AppUser? user = await appUserRepo.getUserById(booking.userId);
      if(booking.staffId != ""){
       staffUserDetails = await appUserRepo.getUserById(booking.staffId);
       staffDetails = await bookingRepo.getStaff(booking.staffId);
      }else{
        staffUserDetails = AppUser(address: "", age: 0, city: "", country: "", email: "", gender: "", image: "no image", name: "", phone: "", position: "", state: "", status: "", terms: false, title: "", uid: "", usertype: "", wallet: 0.0, onlineStatus: "");
        staffDetails = Staff(id: "", about: "", level:"", organizationId:"", qualification: "", rating: 0, reviews: 0, specialization: "", status: "");
      }
      Organization provider = await bookingRepo.getProvider(booking.organizationId);
      emit(GetBookingCardDetailsSuccess(provider, staffDetails, staffUserDetails!, user!));

    }catch(e){
      emit(GetBookingCardDetailsError(e.toString()));
    }
  }
}
