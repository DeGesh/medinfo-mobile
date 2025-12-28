import 'package:degesh/data/models/service.dart';
import 'package:degesh/data/models/staff.dart';

abstract class AddStaffStates{}
class AddStaffInitial extends AddStaffStates{}


class GettingServices extends AddStaffStates{}
class GetServicesError extends AddStaffStates{
  final String message;
  GetServicesError(this.message);
}

class GetServicesSuccess extends AddStaffStates{
  final List<Service> services;
  final Service service;
  GetServicesSuccess(this.services,this.service);
}



class AddingStaff extends AddStaffStates{}
class AddStaffError extends AddStaffStates{
  final String message;
  AddStaffError(this.message);
}

class AddStaffSuccess extends AddStaffStates{
  final String uid;
  AddStaffSuccess(this.uid);
}


class CompletingStaffDetails extends AddStaffStates{}
class CompleteStaffDetailsError extends AddStaffStates{
  final String message;
  CompleteStaffDetailsError(this.message);
}

class CompleteStaffDetailsSuccess extends AddStaffStates{
  final String successMessage;
  CompleteStaffDetailsSuccess(this.successMessage);
}