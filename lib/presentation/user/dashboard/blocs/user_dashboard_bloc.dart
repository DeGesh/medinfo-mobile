import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/booking.dart';
import 'package:degesh/data/models/booking_appointment.dart';
import 'package:degesh/data/models/feed.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/domain/repositories/chat_repo.dart';
import 'package:degesh/domain/repositories/feed_repo.dart';
import 'package:degesh/domain/repositories/notification_repo.dart';
import 'package:degesh/presentation/user/dashboard/blocs/user_dashboard_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserDashboardBloc extends Cubit<UserDashboardStates>{
  final NotificationRepo notificationRepo;
  final ChatRepo chatRepo;
  final BookingRepo bookingRepo;
  final FeedRepo feedRepo;
  UserDashboardBloc({required this.bookingRepo,required this.chatRepo,required this.feedRepo,required this.notificationRepo}) : super(DashboardInitial());



    void getDashboardData(AppUser user) async{
     
       try{
           emit(PageLoading());
          List<Organization> providers;
        int pendingNotifications = await notificationRepo.getUserPendingNotifications(user.uid);
        int unreadMessages = await chatRepo.getUserUnreadChat(user.uid);
        BookingAppointment? latestAppointment = await bookingRepo.getUserLatestAppointment(user.uid);
        Booking? latestBooking  = await bookingRepo.getUserLatestBooking(user.uid);
         providers = await bookingRepo.getProvidersByCountry(user.country, 10);
        if(providers.isEmpty){
         providers = await bookingRepo.getAllProviders(10);
        }
        List<Feed> feeds = await feedRepo.getFeeds(5);
        print(providers[0]);
        emit(PageLoaded(unreadMessages, pendingNotifications, latestAppointment ?? null, latestBooking ?? null, providers, feeds));
      
       }catch(e){
        emit(PageLoadingError(e.toString()));
       }
    }

}