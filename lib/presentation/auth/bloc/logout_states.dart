abstract class LogoutStates{}
class LogoutInitial extends LogoutStates{}
class LoggingOut extends LogoutStates{}
class LogoutError extends LogoutStates{
  final String message;
  LogoutError(this.message);
}

class LogoutSuccess extends LogoutStates{
  final String successMessage;
  LogoutSuccess(this.successMessage);
}