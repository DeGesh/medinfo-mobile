import 'package:degesh/data/models/organization.dart';
import 'package:degesh/data/models/subscription_package.dart';

abstract class SubscriptionStates{}
class SubscriptionInitial extends SubscriptionStates{}
class GettingSubscriptionPackages extends SubscriptionStates{}
class GetSubscriptionPackagesError extends SubscriptionStates{
  final String message;
  GetSubscriptionPackagesError(this.message);
}
class GetSubscriptionPackagesSuccess extends SubscriptionStates{
  final List<SubscriptionPackage> subscriptionPackages;
  GetSubscriptionPackagesSuccess(this.subscriptionPackages);
}


class ProcessingPayment extends SubscriptionStates{}
class ProcessPaymentError extends SubscriptionStates{
  final String message;
  ProcessPaymentError(this.message);
}

class ProcessPaymentSuccess extends SubscriptionStates{
  final Organization organization;
  ProcessPaymentSuccess(this.organization);
}