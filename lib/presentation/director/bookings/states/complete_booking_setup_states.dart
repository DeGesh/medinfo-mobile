abstract class CompleteBookingSetupStates{}
class CompleteBookingSetupInitial extends CompleteBookingSetupStates{}
class SavingBookingSetup extends CompleteBookingSetupStates{}
class SaveBookingSetupError extends CompleteBookingSetupStates{
  final String message;
  SaveBookingSetupError(this.message);
}

class SaveBookingSetupSuccess extends CompleteBookingSetupStates{
  final String successMessage;
  SaveBookingSetupSuccess(this.successMessage);
}