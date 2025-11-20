import 'package:food_app/features/auth/bloc/auth_bloc.dart';
import 'package:food_app/features/auth/bloc/auth_state.dart';
import 'package:food_app/router/controller/go_router_refresh_stream.dart';
import 'package:food_app/screens/home_screen.dart';
import 'package:food_app/screens/login_screen.dart';
import 'package:food_app/screens/restaurant_details_screen.dart';
import 'package:food_app/screens/signup_screen.dart';
import 'package:food_app/screens/verification_screen.dart';
import 'package:go_router/go_router.dart';

GoRouter routerConfig(AuthBloc authBloc) {
  return GoRouter(
    refreshListenable: GoRouterRefreshStream(authBloc.stream),
    redirect: (context, state) {
      final status = authBloc.state.status;
      final location = state.matchedLocation;

      if (status == AuthStatusEnum.checking) {
        return state.matchedLocation;
      }

      final isGoingToLogin = location == '/';
      final isGoingToSignup = location == '/signup';
      final isGoingToVerification = location == '/verification';

      if (status == AuthStatusEnum.unauthenticated &&
          !isGoingToLogin &&
          !isGoingToSignup &&
          !isGoingToVerification) {
        return '/';
      }

      if (status == AuthStatusEnum.authenticated &&
          (isGoingToLogin || isGoingToSignup || isGoingToVerification)) {
        return '/home';
      }

      return null;
    },

    routes: [
      GoRoute(path: '/', builder: (_, __) => const LoginScreen()),
      GoRoute(path: '/signup', builder: (_, __) => const SignupScreen()),
      GoRoute(
        path: '/verification',
        builder: (_, __) => const VerificationScreen(),
      ),
      GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
      GoRoute(
        path: '/details',
        builder: (_, __) => const RestaurantDetailsScreen(),
      ),
    ],
  );
}
