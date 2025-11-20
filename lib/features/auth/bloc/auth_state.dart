enum AuthStatusEnum {
  initial,
  authenticated,
  unauthenticated,
  checking,
}

class AuthState {
  final AuthStatusEnum? status;
  final String? token;
  final String? errorMessage;

  const AuthState({
    this.status,
    this.token,
    this.errorMessage,
  });

  AuthState copyWith({
    AuthStatusEnum? status,
    String? token,
    String? errorMessage,
  }) {
    return AuthState(
      status: status ?? this.status,
      token: token ?? this.token,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  bool get isAuthenticated => status == AuthStatusEnum.authenticated;
  bool get isLoading => status == AuthStatusEnum.checking;
}
