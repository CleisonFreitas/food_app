import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/core/http/api_core.dart';
import 'package:food_app/features/auth/bloc/auth_bloc.dart';
import 'package:food_app/features/auth/bloc/auth_event.dart';
import 'package:food_app/router/router_config.dart';
import 'package:food_app/setup_get_it.dart';
import 'package:go_router/go_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await ApiCore().init();
  setup();

  final authBloc = getIt<AuthBloc>();

  // 1. Create router BEFORE dispatching Initialize
  final router = routerConfig(authBloc);

  runApp(MyApp(router: router, authBloc: authBloc));

  // 2. Only fire initialization AFTER first frame
  WidgetsBinding.instance.addPostFrameCallback((_) {
    authBloc.add(AuthInitialize());
  });
}

class MyApp extends StatelessWidget {
  final GoRouter router;
  final AuthBloc authBloc;

  const MyApp({
    super.key,
    required this.router,
    required this.authBloc,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: authBloc,
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: router,
      ),
    );
  }
}
