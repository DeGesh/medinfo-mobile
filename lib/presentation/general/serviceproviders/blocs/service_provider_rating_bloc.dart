import 'package:degesh/data/models/organization.dart';
import 'package:degesh/domain/repositories/booking_repo.dart';
import 'package:degesh/presentation/general/serviceproviders/states/service_provider_rating_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServiceProviderRatingBloc extends Cubit<ServiceProviderRatingStates>{
  final BookingRepo bookingRepo;
  ServiceProviderRatingBloc({required this.bookingRepo}) : super(ServiceProviderRatingInitial());

  void rateServiceProvider(Organization serviceProvider,String uid,int rating) async{
    try{
      emit(RatingServiceProvider());
      String responseData = await bookingRepo.rateServiceProvider(serviceProvider.id, uid, rating);
      if(responseData == "rating submitted"){
      emit(RateProviderSuccess("rating submitted successfully"));
      }else{
        emit(RateProviderError(responseData));
      }
    }catch(e){
      emit(RateProviderError(e.toString()));
    }
  }
}