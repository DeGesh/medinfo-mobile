abstract class DeleteWeightStates{}
class DeleteWeightInitial extends DeleteWeightStates{}
class DeletingWeight extends  DeleteWeightStates{}
class DeleteWeightError extends  DeleteWeightStates{
  final String message;
  DeleteWeightError(this.message);

}

class DeleteWeightSuccess extends  DeleteWeightStates{
  final int weightIndex;
  DeleteWeightSuccess(this.weightIndex);
}