import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/core/http/api_core.dart';
import 'package:food_app/services/auth/auth_service.dart';
import 'package:food_app/setup_get_it.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final _authService = getIt<AuthService>();

  AuthBloc() : super(const AuthState()) {
    on<AuthInitialize>(_onInitialize);
    on<AuthLoggedIn>(_onLoggedIn);
    on<AuthLoggedOut>(_onLoggedOut);
    on<LoginSubmitted>(_onLoginSubmitted);
  }

  Future<void> _onInitialize(
    AuthInitialize event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatusEnum.checking));
    final api = ApiCore();

    if (!api.isAuthenticated) {
      emit(state.copyWith(status: AuthStatusEnum.unauthenticated));
      return;
    }

    try {
      final valid = await _authService.me();
      if (valid) {
        emit(
          state.copyWith(
            status: AuthStatusEnum.authenticated,
            token: api.token,
          ),
        );
      } else {
        await api.clearToken();
        emit(state.copyWith(status: AuthStatusEnum.unauthenticated));
      }
    } catch (_) {
      await api.clearToken();
      emit(state.copyWith(status: AuthStatusEnum.unauthenticated));
    }
  }

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatusEnum.checking, errorMessage: null));

    try {
      await _authService.login(event.email, event.senha);
      emit(state.copyWith(status: AuthStatusEnum.authenticated));
    } on DioException catch (e) {
      final data = e.response?.data;
      emit(
        state.copyWith(
          status: AuthStatusEnum.unauthenticated,
          errorMessage: data['message'] ?? e.toString(),
        ),
      );
    }
  }

  void _onLoggedIn(AuthLoggedIn event, Emitter<AuthState> emit) {
    emit(
      state.copyWith(status: AuthStatusEnum.authenticated, token: event.token),
    );
  }

  void _onLoggedOut(AuthLoggedOut event, Emitter<AuthState> emit) {
    emit(state.copyWith(status: AuthStatusEnum.unauthenticated, token: null));
  }
}
