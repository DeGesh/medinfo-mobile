import 'package:degesh/data/models/organization.dart';

abstract class OrganizationStates{}
class OrganizationInitial extends OrganizationStates{}
class CreatingOrganization extends OrganizationStates{}
class CreateOrganizationError extends OrganizationStates{
  final String message;
  CreateOrganizationError(this.message);
}

class CreateOrganizationSuccess extends OrganizationStates{
  final Organization organization;
  CreateOrganizationSuccess(this.organization);
}


class UpdatingOrganization extends OrganizationStates{}
class UpdateOrganizationError extends OrganizationStates{
  final String message;
  UpdateOrganizationError(this.message);
}

class UpdateOrganizationSuccess extends OrganizationStates{
  final Organization organization;
  UpdateOrganizationSuccess(this.organization);
}


class UpdatingLicense extends OrganizationStates{}
class UpdateLicenseError extends OrganizationStates{
  final String message;
  UpdateLicenseError(this.message);
}

class UpdateLicenseSuccess extends OrganizationStates{
  Organization organization;
  UpdateLicenseSuccess(this.organization);
}