import 'package:degesh/data/models/organization.dart';

abstract class UserServiceProviderStates{}
class UserServiceProviderInitial extends UserServiceProviderStates{}
class GettingServiceProviers extends UserServiceProviderStates{}
class GetServiceProvidersError extends UserServiceProviderStates{
  final String message;
  GetServiceProvidersError(this.message);
}

class GetServiceProvidersSuccess extends UserServiceProviderStates{
  final List<Organization> providers;
  GetServiceProvidersSuccess(this.providers);
}
