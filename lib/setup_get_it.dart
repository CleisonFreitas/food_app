import 'package:food_app/features/auth/bloc/auth_bloc.dart';
import 'package:food_app/services/auth/auth_service.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setup() {
  getIt.registerLazySingleton<AuthBloc>(() => AuthBloc());
  getIt.registerLazySingleton<AuthService>(() => AuthService());
}