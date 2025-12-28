import 'package:degesh/data/models/temperature.dart';

abstract class UserTemperatureStates{}
class UserTemperatureInitial extends UserTemperatureStates{}
class GettingUserTemperature extends UserTemperatureStates{}
class GettingUserTemperatureError extends UserTemperatureStates{
  final String message;
  GettingUserTemperatureError(this.message);
}
class GettingUserTemperatureSuccess extends UserTemperatureStates{
  final List<Temperature> temperatures;
  GettingUserTemperatureSuccess(this.temperatures);
}


class AddingTemperature extends UserTemperatureStates{}
class AddingTemperatureError extends UserTemperatureStates{
  final String message;
  AddingTemperatureError(this.message);
}
class AddingTemperatureSuccess extends UserTemperatureStates{}