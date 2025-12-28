import 'package:degesh/data/models/app_user.dart';
import 'package:degesh/data/models/staff.dart';

abstract class ServiceProviderDetailsStates{}
class ServiceProviderDetailsInitial extends ServiceProviderDetailsStates{}
class GettingServiceProviderDetails extends ServiceProviderDetailsStates{}
class GetServiceProviderDetailsError extends ServiceProviderDetailsStates{
  final String message;
  GetServiceProviderDetailsError(this.message);
}
class GetServiceProviderDetailsSuccess extends ServiceProviderDetailsStates{
  final AppUser director;
  final List<Staff> staffs;
  GetServiceProviderDetailsSuccess(this.director,this.staffs);
}