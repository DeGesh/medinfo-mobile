import 'package:degesh/data/models/patients.dart';

abstract class DirectorPatientsStates{}
class DirectorPatientsInitial extends DirectorPatientsStates{}
class GettingPatients extends DirectorPatientsStates{}
class GetPatientsError extends DirectorPatientsStates{
  final String message;
  GetPatientsError(this.message);
}
class GetPatientsSuccess extends DirectorPatientsStates{
  final List<Patients> patients;
  GetPatientsSuccess(this.patients);
}



class SearchPatients extends DirectorPatientsStates{
  List<Patients> patients;
  SearchPatients(this.patients);
}