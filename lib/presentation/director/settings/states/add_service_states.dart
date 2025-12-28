import 'package:degesh/data/models/service.dart';

abstract class AddServiceStates{}
class AddServiceInitial extends AddServiceStates{}
class AddingService extends AddServiceStates{}

class AddServiceError extends AddServiceStates{
  final String message;
  AddServiceError(this.message);
}

class AddServiceSuccess extends AddServiceStates{
  final Service service;
  AddServiceSuccess(this.service);
}

class UpdatingService extends AddServiceStates{}
class UpdateServiceError extends AddServiceStates{
  final String message;
  UpdateServiceError(this.message);
}

class UpdateServiceSuccess extends AddServiceStates{
  final Service service;
  final int serviceIndex;
  UpdateServiceSuccess(this.service,this.serviceIndex);
}



class DeleteingService extends AddServiceStates{}
class DeleteServiceError extends AddServiceStates{
  final String message;
  DeleteServiceError(this.message);
}

class DeleteServiceSuccess extends AddServiceStates{
  final int serviceIndex;
  DeleteServiceSuccess(this.serviceIndex);
}