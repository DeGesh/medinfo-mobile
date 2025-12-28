abstract class DeleteSugarLevelStates{}
class DeleteSugarLevelInitial extends DeleteSugarLevelStates{}
class DeletingSugarLevel extends DeleteSugarLevelStates{}
class DeleteSugarLevelError extends DeleteSugarLevelStates{
  final String message;
  DeleteSugarLevelError(this.message);
}
class DeleteSugarLevelSuccess extends DeleteSugarLevelStates{
  final int sugarLevelIndex;
  DeleteSugarLevelSuccess(this.sugarLevelIndex);
}