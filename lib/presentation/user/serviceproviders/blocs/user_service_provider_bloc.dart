import 'package:degesh/data/models/organization.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/presentation/user/serviceproviders/states/user_service_provider_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserServiceProviderBloc extends Cubit<UserServiceProviderStates>{
  final BookingRepo bookingRepo;
  UserServiceProviderBloc({required this.bookingRepo}) : super(UserServiceProviderInitial());

  void getProviders() async{
   try{
    emit(GettingServiceProviers());
    List<Organization> allProviders = await bookingRepo.getAllProviders(400);
    emit(GetServiceProvidersSuccess(allProviders));
   }catch(e){
    emit(GetServiceProvidersError(e.toString()));
   }
  }
}