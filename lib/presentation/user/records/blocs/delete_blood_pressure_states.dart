abstract class DeleteBloodPressureStates{}
class DeleteBloodPressureInitial extends DeleteBloodPressureStates{}
class DeletingBloodPressure extends DeleteBloodPressureStates{}
class DeleteBloodPressureError extends DeleteBloodPressureStates{
  final String message;
  DeleteBloodPressureError(this.message);
}

class DeleteBloodPressureSuccess extends DeleteBloodPressureStates{
  final int bloodPressureIndex;
  DeleteBloodPressureSuccess(this.bloodPressureIndex);
}