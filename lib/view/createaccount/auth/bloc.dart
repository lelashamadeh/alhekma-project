import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:alhekmah/view/createaccount/auth_service.dart';
import 'package:alhekmah/view/createaccount/auth_model.dart';
import 'event.dart';
import 'state.dart';

class SignupBloc extends Bloc<SignupEvent, SignupState> {
  final AuthService authService;

  SignupBloc(this.authService) : super(SignupInitial()) {
    on<SignupSubmitted>(_onSignupSubmitted);
  }

  Future<void> _onSignupSubmitted(
    SignupSubmitted event,
    Emitter<SignupState> emit,
  ) async {
    emit(SignupLoading());

    try {
      final authModel = AuthSignUpModel(
        username: event.username,
        email: event.email,
        password: event.password,
      );

      final response = await authService.signup(authModel);
      emit(SignupSuccess(response: response));
    } catch (e) {
      emit(SignupError(errorMessage: e.toString()));
    }
  }
}
