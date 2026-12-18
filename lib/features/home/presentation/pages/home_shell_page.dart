import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/route_names.dart';

class HomeShellPage extends ConsumerWidget {
  const HomeShellPage({super.key, required this.child});

  final Widget child;

  static const List<_NavItem> _items = [
    _NavItem(
      label: 'Home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
      path: RouteNames.homePath,
    ),
    _NavItem(
      label: 'Pay',
      icon: Icons.payments_outlined,
      selectedIcon: Icons.payments,
      path: RouteNames.paymentHistoryPath,
    ),
    _NavItem(
      label: 'Equb',
      icon: Icons.savings_outlined,
      selectedIcon: Icons.savings,
      path: RouteNames.equbPath,
    ),
    _NavItem(
      label: 'Iddir',
      icon: Icons.volunteer_activism_outlined,
      selectedIcon: Icons.volunteer_activism,
      path: RouteNames.iddirPath,
    ),
    _NavItem(
      label: 'More',
      icon: Icons.menu,
      selectedIcon: Icons.menu,
      path: RouteNames.morePath,
    ),
  ];

  int _currentIndex(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    final index = _items.indexWhere(
      (item) =>
          location == item.path ||
          (item.path != RouteNames.homePath &&
              location.startsWith(item.path)),
    );
    return index < 0 ? 0 : index;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = _currentIndex(context);

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) {
          final path = _items[i].path;
          if (path == RouteNames.morePath) {
            context.push(path);
          } else {
            context.go(path);
          }
        },
        destinations: _items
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