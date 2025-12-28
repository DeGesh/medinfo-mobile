import 'package:degesh/data/models/weight.dart';

abstract class UserWeightStates{}

class UserWeightInitial extends UserWeightStates{}
class GettingWeight extends UserWeightStates{}
class GettingWeightError extends UserWeightStates{
  final String message;
  GettingWeightError(this.message);
}

class GettingWeightSuccess extends UserWeightStates{
  List<Weight> weights;
  double height;
  GettingWeightSuccess(this.weights,this.height);
}

class AddingWeight extends UserWeightStates{}
class AddingWeightError extends UserWeightStates{
  final String message;
  AddingWeightError(this.message);
}
class AddingWeightSuccess extends UserWeightStates{}



