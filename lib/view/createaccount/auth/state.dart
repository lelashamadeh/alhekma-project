abstract class SignupState {}

class SignupInitial extends SignupState {}

class SignupLoading extends SignupState {}

class SignupSuccess extends SignupState {
  final Map<String, dynamic> response;
  SignupSuccess({required this.response});
}

class SignupError extends SignupState {
  final String errorMessage;
  SignupError({required this.errorMessage});
}
