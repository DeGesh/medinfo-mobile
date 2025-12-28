
import 'package:degesh/data/models/app_user.dart';

abstract class SignupStates{}

// creating account states
class SignupInitial extends SignupStates{}
class SigningUp extends SignupStates{}
class SignupSuccess extends SignupStates{
  String uid;
  String password;
  SignupSuccess(this.uid,this.password);
}
class SignupError extends SignupStates{
  final String message;
  SignupError(this.message);
}


//updating term states
class UpdatingTerm extends SignupStates{}
class UpdatingTermSuccess extends SignupStates{
  String uid;
  String password;
  UpdatingTermSuccess(this.uid,this.password);
}

class UpdatingTermError extends SignupStates{
  final String  message;
  UpdatingTermError(this.message);
}


class UpdatingImage extends SignupStates{}
class UpdatingImageError extends SignupStates{
  final String message;
  UpdatingImageError(this.message);
}
class UpdatingImageSuccess extends SignupStates{
  final AppUser user;
  UpdatingImageSuccess(this.user);
}



class SkippingImage extends SignupStates{}
class SkippingImageError extends SignupStates{
  final String message;
  SkippingImageError(this.message);
}

class SkippingImageSuccess extends SignupStates{
  final AppUser user;
  SkippingImageSuccess(this.user);
}


