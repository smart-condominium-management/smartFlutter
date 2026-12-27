import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/authentication/presentation/pages/registration_page.dart';
import '../../features/announcements/data/models/announcement.dart';
import '../../features/announcements/presentation/pages/announcement_detail_page.dart';
import '../../features/announcements/presentation/pages/announcements_page.dart';
import '../../features/authentication/presentation/pages/change_password_page.dart';
import '../../features/authentication/presentation/pages/login_page.dart';
import '../../features/equb/data/models/equb.dart';
import '../../features/equb/presentation/pages/equb_detail_page.dart';
import '../../features/equb/presentation/pages/equb_page.dart';
import '../../features/home/presentation/pages/home_shell_page.dart';
import '../../features/home/presentation/pages/more_page.dart';
import '../../features/home/presentation/pages/placeholder_home_page.dart';
import '../../features/iddir/data/models/iddir.dart';
import '../../features/iddir/presentation/pages/iddir_detail_page.dart';
import '../../features/iddir/presentation/pages/iddir_page.dart';
import '../../features/maintenance/presentation/pages/maintenance_history_page.dart';
import '../../features/maintenance/presentation/pages/maintenance_submission_page.dart';
import '../../features/notifications/presentation/pages/notifications_page.dart';
import '../../features/payments/presentation/pages/payment_history_page.dart';
import '../../features/payments/presentation/pages/payment_submission_page.dart';
import '../../features/lost_found/data/models/lost_found_item.dart';
import '../../features/lost_found/presentation/pages/lost_found_create_page.dart';
import '../../features/lost_found/presentation/pages/lost_found_detail_page.dart';
import '../../features/lost_found/presentation/pages/lost_found_page.dart';
import '../network/auth_session.dart';
import 'route_names.dart';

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
      final isRegisterPage = currentLocation == RouteNames.registerPath;
      final isLoginPage = currentLocation == RouteNames.loginPath;
      final isChangePasswordPage =
          currentLocation == RouteNames.changePasswordPath;

      if (sessionStatus == AuthSessionStatus.unknown) {
        return null;
      }

      if (sessionStatus == AuthSessionStatus.passwordChangeRequired) {
        if (!isChangePasswordPage) {
          return RouteNames.changePasswordPath;
        }
        return null;
      }

      if (sessionStatus == AuthSessionStatus.authenticated) {
        if (isLoginPage || isChangePasswordPage) {
          return RouteNames.homePath;
        }
        return null;
      }

      if (sessionStatus == AuthSessionStatus.unauthenticated ||
          sessionStatus == AuthSessionStatus.pendingVerification ||
          sessionStatus == AuthSessionStatus.suspended) {
        if (!isLoginPage && !isRegisterPage) {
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
            name: RouteNames.register,
            path: RouteNames.registerPath,
            builder: (context, state) => const RegistrationPage(),
          ),
          GoRoute(
            name: RouteNames.changePassword,
            path: RouteNames.changePasswordPath,
            builder: (context, state) => const ChangePasswordPage(),
          ),

      ShellRoute(
        builder: (context, state, child) => HomeShellPage(child: child),
        routes: [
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
          GoRoute(
            name: RouteNames.maintenanceHistory,
            path: RouteNames.maintenanceHistoryPath,
            builder: (context, state) => const MaintenanceHistoryPage(),
          ),
          GoRoute(
            name: RouteNames.maintenanceSubmission,
            path: RouteNames.maintenanceSubmissionPath,
            builder: (context, state) =>
                const MaintenanceSubmissionPage(),
          ),
          GoRoute(
            name: RouteNames.announcements,
            path: RouteNames.announcementsPath,
            builder: (context, state) => const AnnouncementsPage(),
          ),
          GoRoute(
            name: RouteNames.announcementDetail,
            path: RouteNames.announcementDetailPath,
            builder: (context, state) {
              final announcement = state.extra;
              if (announcement is! Announcement) {
                return const AnnouncementsPage();
              }
              return AnnouncementDetailPage(
                announcement: announcement,
              );
            },
          ),
          GoRoute(
            name: RouteNames.notifications,
            path: RouteNames.notificationsPath,
            builder: (context, state) => const NotificationsPage(),
          ),
          GoRoute(
            name: RouteNames.equb,
            path: RouteNames.equbPath,
            builder: (context, state) => const EqubPage(),
          ),
          GoRoute(
            name: RouteNames.equbDetail,
            path: RouteNames.equbDetailPath,
            builder: (context, state) {
              final id = state.pathParameters['id'] ?? '';
              final extra = state.extra;
              return EqubDetailPage(
                equbId: id,
                initialEqub: extra is Equb ? extra : null,
              );
            },
          ),
          GoRoute(
            name: RouteNames.iddir,
            path: RouteNames.iddirPath,
            builder: (context, state) => const IddirPage(),
          ),
          GoRoute(
            name: RouteNames.iddirDetail,
            path: RouteNames.iddirDetailPath,
            builder: (context, state) {
              final id = state.pathParameters['id'] ?? '';
              final extra = state.extra;
              return IddirDetailPage(
                iddirId: id,
                initialIddir: extra is Iddir ? extra : null,
              );
            },
          ),
          GoRoute(
            name: RouteNames.more,
            path: RouteNames.morePath,
            builder: (context, state) => const MorePage(),
          ),
                    GoRoute(
            name: RouteNames.lostFound,
            path: RouteNames.lostFoundPath,
            builder: (context, state) => const LostFoundPage(),
          ),
          GoRoute(
            name: RouteNames.lostFoundCreate,
            path: RouteNames.lostFoundCreatePath,
            builder: (context, state) =>
                const LostFoundCreatePage(),
          ),
          GoRoute(
            name: RouteNames.lostFoundDetail,
            path: RouteNames.lostFoundDetailPath,
            builder: (context, state) {
              final id = state.pathParameters['id'] ?? '';
              final extra = state.extra;
              return LostFoundDetailPage(
                itemId: id,
                initialItem: extra is LostFoundItem ? extra : null,
              );
            },
          ),
        ],
      ),
    ],
  );
});