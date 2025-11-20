abstract class AuthEvent {}

class AuthInitialize extends AuthEvent {}

class AuthLoggedIn extends AuthEvent {
  final String token;
  AuthLoggedIn(this.token);
}

class AuthLoggedOut extends AuthEvent {}

class LoginSubmitted extends AuthEvent {
  final String email;
  final String senha;
  LoginSubmitted({required this.email, required this.senha});
}
