import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/error_localizer.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/lost_found_repository.dart';
import '../../data/models/lost_found_item.dart';
import '../providers/lost_found_provider.dart';

class LostFoundDetailPage extends ConsumerWidget {
  const LostFoundDetailPage({
    super.key,
    required this.itemId,
    this.initialItem,
  });

  final String itemId;
  final LostFoundItem? initialItem;

   Future<void> _claim(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(lostFoundRepositoryProvider).startClaim(itemId);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).lostFoundClaimStarted),
          backgroundColor: Colors.green,
        ),
      );
    } on NotFoundException {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Claim / chat is not available yet.'),
        ),
      );
    } catch (error) {
      if (!context.mounted) return;
      final l10n = AppLocalizations.of(context);
      final msg = error is AppException
          ? AppErrorLocalizer.messageForException(l10n, error)
          : l10n.errUnknown;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(msg),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    // If we already have the item from the list, do not call the
    // (currently missing) GET /lost-found/:id endpoint.
    if (initialItem != null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.lostFoundDetailTitle)),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: _DetailBody(
                item: initialItem!,
                onClaim: () => _claim(context, ref),
              ),
            ),
          ),
        ),
      );
    }

    final itemAsync = ref.watch(lostFoundDetailProvider(itemId));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.lostFoundDetailTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: itemAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) {
                final msg = error is AppException
                    ? AppErrorLocalizer.messageForException(l10n, error)
                    : l10n.errUnknown;
                return Center(child: Text(msg));
              },
              data: (item) => _DetailBody(
                item: item,
                onClaim: () => _claim(context, ref),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailBody extends StatelessWidget {
  const _DetailBody({required this.item, required this.onClaim});

  final LostFoundItem item;
  final VoidCallback onClaim;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        if (item.photoUrl != null && item.photoUrl!.isNotEmpty)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              item.photoUrl!,
              height: 220,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const SizedBox.shrink(),
            ),
          ),
        const SizedBox(height: 16),
        Text(
          item.title,
          style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text('${item.type} • ${item.status}'),
        const SizedBox(height: 12),
        Text(item.description),
        const SizedBox(height: 12),
        Text('Location: ${item.location}'),
        if (item.reporterName != null)
          Text('Reported by: ${item.reporterName}'),
        const SizedBox(height: 24),
        if (item.status == 'OPEN')
          FilledButton.icon(
            onPressed: onClaim,
            icon: const Icon(Icons.chat_outlined),
            label: Text(l10n.lostFoundClaim),
          ),
      ],
    );
  }
}