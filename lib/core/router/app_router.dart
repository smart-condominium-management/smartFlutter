
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/authentication/presentation/pages/change_password_page.dart';
import '../../features/authentication/presentation/pages/login_page.dart';
import '../../features/home/presentation/pages/placeholder_home_page.dart';
import '../network/auth_session.dart';
import 'route_names.dart';
import '../../features/payments/presentation/pages/payment_history_page.dart';
import '../../features/payments/presentation/pages/payment_submission_page.dart';
/// Notifies GoRouter when the authentication session changes.
class _AuthSessionRefresh extends ChangeNotifier {
  void refresh() {
    notifyListeners();
  }
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final authRefresh = _AuthSessionRefresh();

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
      final currentLocation = state.matchedLocation;

      final isLoginPage =
          currentLocation == RouteNames.loginPath;

      final isChangePasswordPage =
          currentLocation == RouteNames.changePasswordPath;

      // Wait for the initial authentication check.
      if (sessionStatus == AuthSessionStatus.unknown) {
        return null;
      }

      // A resident who must change their temporary password
      // can only access the change-password page.
      if (sessionStatus ==
          AuthSessionStatus.passwordChangeRequired) {
        if (!isChangePasswordPage) {
          return RouteNames.changePasswordPath;
        }

        return null;
      }

      // Fully authenticated residents should access the home page.
      if (sessionStatus == AuthSessionStatus.authenticated) {
        if (isLoginPage || isChangePasswordPage) {
          return RouteNames.homePath;
        }

        return null;
      }

      // Residents without an authenticated session must log in.
      if (sessionStatus == AuthSessionStatus.unauthenticated ||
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
        name: RouteNames.changePassword,
        path: RouteNames.changePasswordPath,
        builder: (context, state) => const ChangePasswordPage(),
      ),
      GoRoute(
        name: RouteNames.home,
        path: RouteNames.homePath,
        builder: (context, state) => const PlaceholderHomePage(),
      ),
      GoRoute(
        name: RouteNames.paymentHistory,
        path: RouteNames.paymentHistoryPath,
        builder: (context, state) => const PaymentHistoryPage(),
      ),
      GoRoute(
        name: RouteNames.paymentSubmission,
        path: RouteNames.paymentSubmissionPath,
        builder: (context, state) => const PaymentSubmissionPage(),
      ),
    ],
  );
});
