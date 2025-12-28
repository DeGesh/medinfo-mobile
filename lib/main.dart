
import 'package:degesh/common/helpers/constants.dart';
import 'package:degesh/common/helpers/theme_helper.dart';
import 'package:degesh/core/assets/app_images.dart';
import 'package:degesh/core/theme/text_input_theme.dart';
import 'package:degesh/data/repository_implementation/app_user_repo_imp.dart';
import 'package:degesh/data/repository_implementation/booking_repo_imp.dart';
import 'package:degesh/data/repository_implementation/chat_repo_imp.dart';
import 'package:degesh/data/repository_implementation/feed_repo_imp.dart';
import 'package:degesh/data/repository_implementation/notification_repo_imp.dart';
import 'package:degesh/data/repository_implementation/organization_repo_imp.dart';
import 'package:degesh/data/repository_implementation/record_repo_imp.dart';
import 'package:degesh/data/repository_implementation/storage_repo_imp.dart';
import 'package:degesh/data/repository_implementation/transaction_repo_imp.dart';
import 'package:degesh/presentation/auth/bloc/auth_bloc.dart';
import 'package:degesh/presentation/auth/bloc/auth_states.dart';
import 'package:degesh/presentation/auth/bloc/login_bloc.dart';
import 'package:degesh/presentation/auth/bloc/logout_bloc.dart';
import 'package:degesh/presentation/auth/bloc/signup_bloc.dart';
import 'package:degesh/presentation/director/bookings/blocs/booked_user_details_bloc.dart';
import 'package:degesh/presentation/director/bookings/blocs/booking_schedule_bloc.dart';
import 'package:degesh/presentation/director/bookings/blocs/booking_setup_bloc.dart';
import 'package:degesh/presentation/director/bookings/blocs/complete_booking_setup_bloc.dart';
import 'package:degesh/presentation/director/bookings/blocs/director_booking_bloc.dart';
import 'package:degesh/presentation/director/chats/staffchat/blocs/director_staff_chat_audio_message_bloc.dart';
import 'package:degesh/presentation/director/chats/staffchat/blocs/director_staff_chat_bloc.dart';
import 'package:degesh/presentation/director/chats/staffchat/blocs/director_staff_chat_image_message_bloc.dart';
import 'package:degesh/presentation/director/chats/staffchat/blocs/director_staff_message_bloc.dart';
import 'package:degesh/presentation/director/chats/userchat/blocs/staff_audio_message_bloc.dart';
import 'package:degesh/presentation/director/chats/userchat/blocs/staff_chat_bloc.dart';
import 'package:degesh/presentation/director/chats/userchat/blocs/staff_chats_bloc.dart';
import 'package:degesh/presentation/director/chats/userchat/blocs/staff_image_message_bloc.dart';
import 'package:degesh/presentation/director/chats/userchat/blocs/staff_message_bloc.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_appbar_bloc.dart';
import 'package:degesh/presentation/director/dashboard/blocs/director_dashboard_bloc.dart';
import 'package:degesh/presentation/director/dashboard/pages/director_dashboard.dart';
import 'package:degesh/presentation/director/patients/blocs/director_patient_bloc.dart';
import 'package:degesh/presentation/director/patients/blocs/director_patient_data_bloc.dart';
import 'package:degesh/presentation/director/patients/blocs/director_patients_bloc.dart';
import 'package:degesh/presentation/director/patients/blocs/find_patients_bloc.dart';
import 'package:degesh/presentation/director/settings/blocs/add_service_bloc.dart';
import 'package:degesh/presentation/director/settings/blocs/organization_bloc.dart';
import 'package:degesh/presentation/director/settings/blocs/services_bloc.dart';
import 'package:degesh/presentation/director/staffs/blocs/add_staff_bloc.dart';
import 'package:degesh/presentation/director/staffs/blocs/director_pay_staff_salary_bloc.dart';
import 'package:degesh/presentation/director/staffs/blocs/director_staff_booking_bloc.dart';
import 'package:degesh/presentation/director/staffs/blocs/director_staff_details_bloc.dart';
import 'package:degesh/presentation/director/staffs/blocs/director_staff_payment_bloc.dart';
import 'package:degesh/presentation/director/staffs/blocs/director_staff_schedule_bloc.dart';
import 'package:degesh/presentation/director/staffs/blocs/staff_bloc.dart';
import 'package:degesh/presentation/director/subscriptions/blocs/subscription_bloc.dart';
import 'package:degesh/presentation/general/feeds/bloc/comments_bloc.dart';
import 'package:degesh/presentation/general/feeds/bloc/delete_comment_bloc.dart';
import 'package:degesh/presentation/general/feeds/bloc/delete_feed_bloc.dart';
import 'package:degesh/presentation/general/feeds/bloc/feed_bloc.dart';
import 'package:degesh/presentation/general/feeds/bloc/load_feed_bloc.dart';
import 'package:degesh/presentation/general/feeds/bloc/post_comment_bloc.dart';
import 'package:degesh/presentation/general/feeds/bloc/user_feeds_bloc.dart';
import 'package:degesh/presentation/general/profile/bloc/profile_bloc.dart';
import 'package:degesh/presentation/general/serviceproviders/blocs/service_provider_details_bloc.dart';
import 'package:degesh/presentation/general/serviceproviders/blocs/service_provider_rating_bloc.dart';
import 'package:degesh/presentation/general/serviceproviders/blocs/staff_details_bloc.dart';
import 'package:degesh/presentation/general/serviceproviders/blocs/staff_user_details_bloc.dart';
import 'package:degesh/presentation/general/staff_booking/blocs/staff_user_booking_bloc.dart';
import 'package:degesh/presentation/startpage/carousel.dart';
import 'package:degesh/presentation/user/booking/blocs/appointment_details_bloc.dart';
import 'package:degesh/presentation/user/booking/blocs/appointment_methods_bloc.dart';
import 'package:degesh/presentation/user/booking/blocs/booking_appointment_bloc.dart';
import 'package:degesh/presentation/user/booking/blocs/booking_card_bloc.dart';
import 'package:degesh/presentation/user/booking/blocs/user_booking_bloc.dart';
import 'package:degesh/presentation/user/chat/blocs/user_audio_message_bloc.dart';
import 'package:degesh/presentation/user/chat/blocs/user_chat_bloc.dart';
import 'package:degesh/presentation/user/chat/blocs/user_chats_bloc.dart';
import 'package:degesh/presentation/user/chat/blocs/user_image_message_bloc.dart';
import 'package:degesh/presentation/user/chat/blocs/user_message_bloc.dart';
import 'package:degesh/presentation/user/dashboard/blocs/user_dashboard_bloc.dart';
import 'package:degesh/presentation/user/dashboard/pages/dashboard.dart';
import 'package:degesh/presentation/user/documents/blocs/add_medical_record_bloc.dart';
import 'package:degesh/presentation/user/documents/blocs/add_prescription_bloc.dart';
import 'package:degesh/presentation/user/documents/blocs/add_test_record_bloc.dart';
import 'package:degesh/presentation/user/documents/blocs/add_treatment_plan_bloc.dart';
import 'package:degesh/presentation/user/documents/blocs/user_medical_records_bloc.dart';
import 'package:degesh/presentation/user/documents/blocs/user_medical_test_results_bloc.dart';
import 'package:degesh/presentation/user/documents/blocs/user_prescription_bloc.dart';
import 'package:degesh/presentation/user/documents/blocs/user_treatment_plans_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/add_medical_condition_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/delete_blood_pressure_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/delete_medical_condition_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/delete_sugar_level_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/delete_temperature_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/delete_weight_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_blood_pressure_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_medical_condition_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_medical_details_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_record_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_sugar_level_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_temperature_bloc.dart';
import 'package:degesh/presentation/user/records/blocs/user_weight_bloc.dart';
import 'package:degesh/presentation/user/serviceproviders/blocs/user_service_provider_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:provider/provider.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
   await dotenv.load(fileName: ".env");
  Stripe.publishableKey = dotenv.env["STRIPE_PUBLISHABLE_KEY"]!;
  await Stripe.instance.applySettings();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final authRepo = AppUserRepoImp();
  final signupRepo = AppUserRepoImp();
  final storageRepo = StorageRepoImp();
  final notificationRepo = NotificationRepoImp();
  final feedRepo = FeedRepoImp();
  final chatRepo = ChatRepoImp();
  final bookingRepo = BookingRepoImp();
  final recordRepo = RecordRepoImp();
  final transactionRepo = TransactionRepoImp();
  final organizationRepo = OrganizationRepoImp();




  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        //director
        BlocProvider<DirectorDashboardBloc>(create: (context) => DirectorDashboardBloc(bookingRepo: bookingRepo, chatRepo: chatRepo, feedRepo: feedRepo, notificationRepo: notificationRepo, transactionRepo: transactionRepo)),
        BlocProvider<DirectorDashboardAppbarBloc>(create:(context) => DirectorDashboardAppbarBloc(chatRepo: chatRepo, feedRepo: feedRepo, notificationRepo: notificationRepo)),
        BlocProvider<OrganizationBloc>(create: (context) => OrganizationBloc(organizationRepo: organizationRepo, storageRepo: storageRepo)),
        BlocProvider<SubscriptionBloc>(create: (context) => SubscriptionBloc(transactionRepo: transactionRepo)),
        BlocProvider<ServicesBloc>(create: (context) => ServicesBloc(organizationRepo: organizationRepo)),
        BlocProvider<AddServiceBloc>(create:(context) => AddServiceBloc(organizationRepo: organizationRepo, storageRepo: storageRepo) ),
        BlocProvider<StaffBloc>(create: (context) => StaffBloc(bookingRepo: bookingRepo, organizationRepo: organizationRepo,appUserRepo: authRepo)),
        BlocProvider<AddStaffBloc>(create:(context) => AddStaffBloc(organizationRepo: organizationRepo,storageRepo: storageRepo)),
        BlocProvider<DirectorStaffChatBloc>(create: (context) => DirectorStaffChatBloc(chatRepo: chatRepo)),
        BlocProvider<DirectorStaffMessageBloc>(create:(context) => DirectorStaffMessageBloc(chatRepo: chatRepo)),
        BlocProvider<DirectorStaffChatAudioMessageBloc>(create: (context) => DirectorStaffChatAudioMessageBloc(chatRepo: chatRepo, storageRepo: storageRepo)),
        BlocProvider<DirectorStaffChatImageMessageBloc>(create: (context) => DirectorStaffChatImageMessageBloc(chatRepo: chatRepo, storageRepo: storageRepo)),
        BlocProvider<DirectorStaffScheduleBloc>(create: (context) => DirectorStaffScheduleBloc(organizationRepo: organizationRepo)),
        BlocProvider<DirectorStaffDetailsBloc>(create: (context) => DirectorStaffDetailsBloc(appUserRepo: authRepo, bookingRepo: bookingRepo, organizationRepo: organizationRepo)),
       BlocProvider<DirectorStaffBookingBloc>(create: (context) => DirectorStaffBookingBloc(organizationRepo: organizationRepo)),
       BlocProvider<DirectorStaffPaymentBloc>(create: (context) => DirectorStaffPaymentBloc(appUserRepo: authRepo, organizationRepo: organizationRepo)),
       BlocProvider<DirectorPayStaffSalaryBloc>(create: (context) => DirectorPayStaffSalaryBloc(organizationRepo: organizationRepo)),
       BlocProvider<DirectorPatientsBloc>(create: (context) => DirectorPatientsBloc(organizationRepo: organizationRepo,appUserRepo: authRepo)),
       BlocProvider<DirectorPatientBloc>(create: (context) => DirectorPatientBloc(appUserRepo: authRepo, bookingRepo: bookingRepo, organizationRepo: organizationRepo)),
       BlocProvider<DirectorPatientDataBloc>(create: (context) => DirectorPatientDataBloc(organizationRepo: organizationRepo,recordRepo: recordRepo )),
       BlocProvider<StaffAudioMessageBloc>(create: (context) => StaffAudioMessageBloc(chatRepo: chatRepo, storageRepo: storageRepo)),
       BlocProvider<StaffChatBloc>(create: (context) => StaffChatBloc(chatRepo: chatRepo)),
       BlocProvider<StaffChatsBloc>(create: (context) => StaffChatsBloc(chatRepo: chatRepo)),
       BlocProvider<StaffImageMessageBloc>(create: (context) => StaffImageMessageBloc(chatRepo: chatRepo, storageRepo: storageRepo)),
       BlocProvider<StaffMessageBloc>(create: (context) => StaffMessageBloc(chatRepo: chatRepo)),
       BlocProvider<FindPatientsBloc>(create: (context) => FindPatientsBloc(appUserRepo: authRepo, organizationRepo: organizationRepo)),
       BlocProvider<DirectorBookingBloc>(create:(context) => DirectorBookingBloc(bookingRepo: bookingRepo)),
       BlocProvider<BookingSetupBloc>(create: (context) => BookingSetupBloc(organizationRepo: organizationRepo, appUserRepo: authRepo, bookingRepo: bookingRepo)),
       BlocProvider<BookedUserDetailsBloc>(create: (context) => BookedUserDetailsBloc(appUserRepo:authRepo)),
       BlocProvider<BookingScheduleBloc>(create: (context) => BookingScheduleBloc(bookingRepo: bookingRepo)),
       BlocProvider<CompleteBookingSetupBloc>(create: (context) => CompleteBookingSetupBloc(bookingRepo: bookingRepo)),
        // user
        BlocProvider<AuthBloc>(create: (context) => AuthBloc(authRepo: authRepo)),
        BlocProvider<LoginBloc>(create: (context) => LoginBloc(appUserRepo: authRepo)),
        BlocProvider<SignupBloc>(create: (context) => SignupBloc(signupRepo: authRepo,storageRepo: storageRepo)),
        BlocProvider<UserDashboardBloc>(create: (context) => UserDashboardBloc(bookingRepo: bookingRepo, chatRepo: chatRepo, feedRepo: feedRepo, notificationRepo: notificationRepo)),
        BlocProvider<ProfileBloc>(create: (context) => ProfileBloc(storageRepo: storageRepo, appUserRepo: authRepo)),
        BlocProvider<UserRecordBloc>(create: (context) => UserRecordBloc(recordRepo: recordRepo)),
        BlocProvider<UserMedicalDetailsBloc>(create: (context) => UserMedicalDetailsBloc(recordRepo: recordRepo)),
        BlocProvider<UserWeightBloc>(create: (context) => UserWeightBloc(recordRepo: recordRepo)),
        BlocProvider<UserBloodPressureBloc>(create: (context) => UserBloodPressureBloc(recordRepo: recordRepo)),
        BlocProvider<UserTemperatureBloc>(create: (context) => UserTemperatureBloc(recordRepo: recordRepo)),
        BlocProvider<UserSugarLevelBloc>(create: (context) => UserSugarLevelBloc(recordRepo: recordRepo)),
        BlocProvider<DeleteWeightBloc>(create: (context) => DeleteWeightBloc(recordRepo: recordRepo)),
        BlocProvider<DeleteTemperatureBloc>(create: (context) => DeleteTemperatureBloc(recordRepo: recordRepo)),
        BlocProvider<DeleteBloodPressureBloc>(create: (context) => DeleteBloodPressureBloc(recordRepo: recordRepo)),
        BlocProvider<DeleteSugarLevelBloc>(create: (context) => DeleteSugarLevelBloc(recordRepo: recordRepo)),
        BlocProvider<UserMedicalConditionBloc>(create: (context) => UserMedicalConditionBloc(recordRepo: recordRepo)),
        BlocProvider<AddMedicalConditionBloc>(create: (context) => AddMedicalConditionBloc(recordRepo: recordRepo)),
        BlocProvider<DeleteMedicalConditionBloc>(create: (context) => DeleteMedicalConditionBloc(recordRepo: recordRepo)),
        BlocProvider<UserMedicalRecordsBloc>(create: (context) => UserMedicalRecordsBloc(recordRepo: recordRepo)),
        BlocProvider<AddMedicalRecordBloc>(create: (context) => AddMedicalRecordBloc(recordRepo: recordRepo, storageRepo: storageRepo)),
        BlocProvider<UserMedicalTestResultsBloc>(create: (context) => UserMedicalTestResultsBloc(recordRepo: recordRepo)),
        BlocProvider<AddTestRecordBloc>(create: (context) => AddTestRecordBloc(recordRepo: recordRepo,storageRepo: storageRepo)),
        BlocProvider<UserTreatmentPlansBloc>(create: (context) => UserTreatmentPlansBloc(recordRepo: recordRepo)),
        BlocProvider<AddTreatmentPlanBloc>(create: (context) => AddTreatmentPlanBloc(recordRepo: recordRepo)),
        BlocProvider<UserPrescriptionBloc>(create: (context) => UserPrescriptionBloc(recordRepo: recordRepo)),
        BlocProvider<AddPrescriptionBloc>(create: (context) => AddPrescriptionBloc(recordRepo: recordRepo)),
        BlocProvider<UserBookingBloc>(create: (context) => UserBookingBloc(bookingRepo: bookingRepo)),
        BlocProvider<ServiceProviderDetailsBloc>(create: (context) => ServiceProviderDetailsBloc(appUserRepo: authRepo, bookingRepo: bookingRepo)),
        BlocProvider<ServiceProviderRatingBloc>(create: (context) => ServiceProviderRatingBloc(bookingRepo: bookingRepo)),
        BlocProvider<StaffUserDetailsBloc>(create: (context) => StaffUserDetailsBloc(appUserRepo: authRepo)),
        BlocProvider<StaffDetailsBloc>(create: (context) => StaffDetailsBloc(bookingRepo: bookingRepo)),
        BlocProvider<BookingCardBloc>(create: (context) => BookingCardBloc(appUserRepo: authRepo, bookingRepo: bookingRepo)),
        BlocProvider<BookingAppointmentBloc>(create: (context)=> BookingAppointmentBloc(appUserRepo: authRepo, bookingRepo: bookingRepo)),
        BlocProvider<FeedBloc>(create: (context) => FeedBloc(feedRepo: feedRepo,storageRepo: storageRepo)),
        BlocProvider<LoadFeedBloc>(create: (context) => LoadFeedBloc(feedRepo: feedRepo, appUserRepo: authRepo)),
        BlocProvider<DeleteFeedBloc>(create: (context) => DeleteFeedBloc(feedRepo: feedRepo)),
        BlocProvider<CommentsBloc>(create: (context) => CommentsBloc(feedRepo: feedRepo)),
        BlocProvider<PostCommentBloc>(create: (context) => PostCommentBloc(feedRepo: feedRepo)),
        BlocProvider<DeleteCommentBloc>(create: (context) => DeleteCommentBloc(feedRepo: feedRepo)),
        BlocProvider<UserFeedsBloc>(create: (context) => UserFeedsBloc(feedRepo: feedRepo)),
        BlocProvider<UserChatsBloc>(create: (context) => UserChatsBloc(chatRepo: chatRepo)),
        BlocProvider<UserChatBloc>(create: (context) => UserChatBloc(chatRepo: chatRepo)),
        BlocProvider<UserMessageBloc>(create: (context) => UserMessageBloc(chatRepo: chatRepo)),
        BlocProvider<UserAudioMessageBloc>(create: (context) => UserAudioMessageBloc(chatRepo: chatRepo, storageRepo: storageRepo)),
        BlocProvider<UserImageMessageBloc>(create: (context) => UserImageMessageBloc(chatRepo: chatRepo, storageRepo: storageRepo)),
        BlocProvider<UserServiceProviderBloc>(create: (context) => UserServiceProviderBloc(bookingRepo: bookingRepo)),
        BlocProvider<LogoutBloc>(create: (context) => LogoutBloc(appUserRepo: authRepo)),
        BlocProvider<AppointmentDetailsBloc>(create: (context) => AppointmentDetailsBloc(bookingRepo: bookingRepo)),
        BlocProvider<AppointmentMethodsBloc>(create: (context) => AppointmentMethodsBloc(bookingRepo: bookingRepo)),

        
        //staff
        BlocProvider<StaffUserBookingBloc>(create: (context) => StaffUserBookingBloc(appUserRepo: authRepo, bookingRepo: bookingRepo))

      ],
      child: MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Degesh',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          titleTextStyle: TextStyle(fontSize:14.0,fontWeight:FontWeight.w600,fontFamily:"Poppins",color:Color(0xFFFFFFFF)),
          backgroundColor: Constants().primaryBackground,
          iconTheme: IconThemeData(color:Color(0xFFFFFFFF),size: 20.0),
          actionsIconTheme: IconThemeData(color:Color(0xFFFFFFFF))
        ),
        inputDecorationTheme: TextInputTheme.textInputTheme
      ),
      home: const MyHomePage(),
    ),
      );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

@override
initState(){
  final authBloc = context.read<AuthBloc>();
  super.initState();
  Future.delayed(const Duration(seconds:3),(){
   authBloc.checkAuth();
  });
}


  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc,AuthStates>(
      listener: (context,state){
        if(state is UnAuthenticated){
         Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => Carousel()), (route) => false);
        }else if(state is Authenticated){
          if(state.user.usertype == "Personal User"){
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => UserDashboard(selectedIndex: 0)),(route) => false);
          }else if(state.user.usertype == "Staff"){
           ScaffoldMessenger.of(context).showSnackBar(ThemeHelper().errorMessage("staff"));
          }else if(state.user.usertype == "Organization"){
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder:(context) => DirectorDashboard(selectedIndex: 0)),(route) => false);
          }else if(state.user.usertype == "Cordinator"){
            //cordinator dashboard
          }
        }
      },
      child: Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Image(image:AssetImage(AppImages.appLogo),height:MediaQuery.of(context).size.height * 0.2),
        )
      ),
    ),

      );
  }
}
