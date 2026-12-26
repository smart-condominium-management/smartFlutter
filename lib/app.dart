import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/constants/app_constants.dart';
import 'core/network/socket_connection_provider.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_provider.dart';
import 'features/authentication/presentation/providers/auth_bootstrap_provider.dart';
import 'features/notifications/presentation/providers/notification_provider.dart';
import 'l10n/app_localizations.dart';
import 'l10n/l10n.dart';
import 'features/lost_found/presentation/providers/lost_found_provider.dart';

/// Root application widget wired to Riverpod, authentication,
/// GoRouter, localization, and theme.
class SmartCondominiumApp extends ConsumerWidget {
  const SmartCondominiumApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(socketConnectionProvider);
    ref.watch(notificationSocketListenerProvider);
    ref.watch(lostFoundSocketListenerProvider);
    final router = ref.watch(appRouterProvider);
    final locale = ref.watch(localeProvider);
    final themeMode = ref.watch(themeModeProvider);

    final authBootstrap = ref.watch(authBootstrapProvider);

    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appName,
      title: AppConstants.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      locale: locale,
      supportedLocales: AppLocaleConfig.supportedLocales,
      localizationsDelegates: AppLocaleConfig.localizationsDelegates,
      routerConfig: router,

      // Wait for the initial authentication check before showing the app.
      builder: (context, child) {
        return authBootstrap.when(
          loading: () => Material(
            child: Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
          error: (error, stackTrace) => Material(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.wifi_off, size: 48),
                    const SizedBox(height: 16),
                    const Text(
                      'Unable to check your session.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () {
                        ref.invalidate(authBootstrapProvider);
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          ),
          data: (_) => child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
