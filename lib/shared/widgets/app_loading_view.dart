import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

/// Reusable centered loading view for future feature screens.
class AppLoadingView extends StatelessWidget {
  const AppLoadingView({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 12),
          Text(message ?? l10n.loading),
        ],
      ),
    );
  }
}
