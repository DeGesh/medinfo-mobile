import 'package:degesh/data/models/sugar_level.dart';

abstract class UserSugarLevelStates{}
class UserSugarLevelInitial extends UserSugarLevelStates{}
class GettingUserSugarLevel extends UserSugarLevelStates{}
class GettingUserSugarLevelError extends UserSugarLevelStates{
  final String message;
  GettingUserSugarLevelError(this.message);
}
class GettingUserSugarLevelSuccess extends UserSugarLevelStates{
  final List<SugarLevel> sugarLevels;
  GettingUserSugarLevelSuccess(this.sugarLevels);
}


class AddingUserSugarLevel extends UserSugarLevelStates{}
class AddingUserSugarLevelError extends UserSugarLevelStates{
  final String message;
  AddingUserSugarLevelError(this.message);
}
class AddingUserSugarLevelSuccess extends UserSugarLevelStates{}
