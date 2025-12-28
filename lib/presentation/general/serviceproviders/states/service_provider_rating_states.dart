abstract class ServiceProviderRatingStates{}
class ServiceProviderRatingInitial extends ServiceProviderRatingStates{}
class RatingServiceProvider extends ServiceProviderRatingStates{}
class RateProviderError extends ServiceProviderRatingStates{
  final String message;
  RateProviderError(this.message);
}

class RateProviderSuccess extends ServiceProviderRatingStates{
  String successMessage;
  RateProviderSuccess(this.successMessage);
}