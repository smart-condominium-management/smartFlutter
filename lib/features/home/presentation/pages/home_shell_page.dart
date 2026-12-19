import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/route_names.dart';
import '../../../../l10n/app_localizations.dart';

class HomeShellPage extends ConsumerWidget {
  const HomeShellPage({super.key, required this.child});

  final Widget child;

  int _currentIndex(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;

    final paths = [
      RouteNames.homePath,
      RouteNames.paymentHistoryPath,
      RouteNames.equbPath,
      RouteNames.iddirPath,
      RouteNames.morePath,
    ];

    final index = paths.indexWhere(
      (path) =>
          location == path ||
          (path != RouteNames.homePath && location.startsWith(path)),
    );

    return index < 0 ? 0 : index;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final index = _currentIndex(context);

    final items = [
      _NavItem(
        label: l10n.navHome,
        icon: Icons.home_outlined,
        selectedIcon: Icons.home,
        path: RouteNames.homePath,
      ),
      _NavItem(
        label: l10n.navPay,
        icon: Icons.payments_outlined,
        selectedIcon: Icons.payments,
        path: RouteNames.paymentHistoryPath,
      ),
      _NavItem(
        label: l10n.navEqub,
        icon: Icons.savings_outlined,
        selectedIcon: Icons.savings,
        path: RouteNames.equbPath,
      ),
      _NavItem(
        label: l10n.navIddir,
        icon: Icons.volunteer_activism_outlined,
        selectedIcon: Icons.volunteer_activism,
        path: RouteNames.iddirPath,
      ),
      _NavItem(
        label: l10n.navMore,
        icon: Icons.menu,
        selectedIcon: Icons.menu,
        path: RouteNames.morePath,
      ),
    ];

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) {
          final path = items[i].path;
          if (path == RouteNames.morePath) {
            context.push(path);
          } else {
            context.go(path);
          }
        },
        destinations: items
            .map(
              (item) => NavigationDestination(
                icon: Icon(item.icon),
                selectedIcon: Icon(item.selectedIcon),
                label: item.label,
              ),
            )
            .toList(),
      ),
    );
  }
}

class _NavItem {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.path,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final String path;
}
