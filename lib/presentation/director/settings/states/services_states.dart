import 'package:degesh/data/models/service.dart';

abstract class ServicesStates{}
class ServicesInitial extends ServicesStates{}
class GettingServices extends ServicesStates{}
class GetServicesError extends ServicesStates{
  final String message;
  GetServicesError(this.message);
}

class GetServicesSuccess extends ServicesStates{
  final List<Service> services;
  GetServicesSuccess(this.services);
}