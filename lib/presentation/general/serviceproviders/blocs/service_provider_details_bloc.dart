import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/organization.dart';
import 'package:degesh/data/models/staff.dart';
import 'package:degesh/domain/repositories/app_user_repo.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/presentation/general/serviceproviders/states/service_provider_details_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServiceProviderDetailsBloc extends Cubit<ServiceProviderDetailsStates>{
  final BookingRepo bookingRepo;
  final AppUserRepo appUserRepo;
 final  List<AppUser> users = [];
  ServiceProviderDetailsBloc({required this.appUserRepo,required this.bookingRepo}) : super(ServiceProviderDetailsInitial());

  void getServiceProviderDetails(Organization serviceProvider) async{
    try{
      emit(GettingServiceProviderDetails());
      List<Staff> staffs = await bookingRepo.getServiceProvidersStaffs(serviceProvider.id);
      if(staffs.isNotEmpty){
        for(Staff staff in staffs){
          AppUser? user = await appUserRepo.getUserById(staff.id);
          if(user != null){
            users.add(user);
          }
        }
      }

      AppUser? director = await appUserRepo.getUserById(serviceProvider.directorId);
      emit(GetServiceProviderDetailsSuccess(director!, staffs));
    }catch(e){
      emit(GetServiceProviderDetailsError(e.toString()));
    }
  }
}