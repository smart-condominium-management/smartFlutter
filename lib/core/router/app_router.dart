
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/authentication/presentation/pages/login_page.dart';
import '../../features/home/presentation/pages/placeholder_home_page.dart';
import '../network/auth_session.dart';
import 'route_names.dart';

/// Notifies GoRouter when the authentication session changes.
class _AuthSessionRefresh extends ChangeNotifier {
  void refresh() {
    notifyListeners();
  }
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final authRefresh = _AuthSessionRefresh();

  // Refresh navigation whenever authentication status changes.
  ref.listen<AuthSessionStatus>(
    authSessionProvider,
    (previous, next) {
      authRefresh.refresh();
    },
  );

  ref.onDispose(() {
    authRefresh.dispose();
  });

  return GoRouter(
    initialLocation: RouteNames.loginPath,
    debugLogDiagnostics: false,
    refreshListenable: authRefresh,

    redirect: (context, state) {
      final sessionStatus = ref.read(authSessionProvider);

      final isLoginPage = state.matchedLocation == RouteNames.loginPath;

      // Wait until the initial authentication check finishes.
      if (sessionStatus == AuthSessionStatus.unknown) {
        return null;
      }

      // Authenticated residents should not return to the login page.
      if (sessionStatus == AuthSessionStatus.authenticated) {
        if (isLoginPage) {
          return RouteNames.homePath;
        }

        return null;
      }

      // Residents without a normal authenticated session cannot access home.
      if (sessionStatus == AuthSessionStatus.unauthenticated ||
          sessionStatus == AuthSessionStatus.passwordChangeRequired ||
          sessionStatus == AuthSessionStatus.pendingVerification ||
          sessionStatus == AuthSessionStatus.suspended) {
        if (!isLoginPage) {
          return RouteNames.loginPath;
        }

        return null;
      }

      return null;
    },

    routes: [
      GoRoute(
        name: RouteNames.login,
        path: RouteNames.loginPath,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        name: RouteNames.home,
        path: RouteNames.homePath,
        builder: (context, state) => const PlaceholderHomePage(),
      ),
    ],
  );
});
