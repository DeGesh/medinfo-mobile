import 'package:degesh/data/models/booking.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/domain/repositories/chat_repo.dart';
import 'package:degesh/domain/repositories/feed_repo.dart';
import 'package:degesh/domain/repositories/notification_repo.dart';
import 'package:degesh/domain/repositories/transaction_repo.dart';
import 'package:degesh/presentation/director/dashboard/states/director_dashboard_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DirectorDashboardBloc extends Cubit<DirectorDashboardStates>{
 final FeedRepo feedRepo;
 final BookingRepo bookingRepo;
 final TransactionRepo transactionRepo;
 final ChatRepo chatRepo;
 final NotificationRepo notificationRepo;
  DirectorDashboardBloc({required this.bookingRepo,required this.chatRepo,required this.feedRepo,required this.notificationRepo,
  required this.transactionRepo
  }) : super(DirectorDashboardInitial());

  Organization organizationData  = Organization(address:"", agencyId:"", city: "", country: "", description: "", directorId: "", id: "", isPackageActive: false, license: "", licenseType: "", logo: "", name: "", packageId: "", specialization: "", staffSize: 0, state: "", status: "");



  void getDashboardData(directorId) async{
     try{
      emit(GettingDirectorData());
      Map<String,dynamic> responseData = await bookingRepo.getServiceProviderDataFromDirector(directorId);
      if(responseData["status"] == false){
        emit(NotRegistered("You have not set up an organization/Hospital Profile,please click on the button below to do so"));
      }else{
        Organization organizationDetails = responseData["organization"];
        organizationData = organizationDetails;
        if(organizationDetails.status == "registered"){
          emit(Registered("Your Organization/Hospital profile has been submitted, please wait for confirmation after your licenses and details has been vaildated"));
        }else if(organizationDetails.status == "confirmed") {
          emit(Confirmed("Your Details have been validated and confirmed, please go ahead to subscribe to one of our packages"));
        }else if(organizationDetails.status == "active"){
          List<Booking> bookings = await bookingRepo.getProviderBookings(organizationDetails.id);
          List<Staff> staffs = await bookingRepo.getServiceProvidersStaffs(organizationDetails.id);
          emit(Active(bookings, bookings.length, staffs.length, organizationData));
        }else if(organizationDetails.status == "expired"){
          emit(Expired("Your subscription has expired, please renew subscription"));
        }
      }
     }catch(e){
      emit(GetDirectorDataError(e.toString()));
     }
  }



     updateOrganization(Organization organization){
      organizationData = organization;
     }


}