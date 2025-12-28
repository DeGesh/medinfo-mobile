abstract class DeleteTemperatureStates{}
class DeleteTemperatureInitial extends DeleteTemperatureStates{}
class DeletingTemperature extends DeleteTemperatureStates{}
class DeleteTemperatureError extends DeleteTemperatureStates{
  final String message;
  DeleteTemperatureError(this.message);
}

class DeleteTemperatureSuccess extends DeleteTemperatureStates{
  final int temperatureIndex;
  DeleteTemperatureSuccess(this.temperatureIndex);
}