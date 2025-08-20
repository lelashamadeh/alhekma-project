import 'package:alhekmah/view/createaccount/auth_model.dart';

abstract class SignupEvent {}

class SignupSubmitted extends SignupEvent {
  final String username;
  final String email;
  final String password;

  SignupSubmitted({
    required this.username,
    required this.email,
    required this.password,
  });
}
