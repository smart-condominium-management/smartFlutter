import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/error_localizer.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/lost_found_repository.dart';
import '../../data/models/lost_found_item.dart';
import '../providers/lost_found_provider.dart';
import 'lost_found_chat_page.dart';

class LostFoundDetailPage extends ConsumerWidget {
  const LostFoundDetailPage({
    super.key,
    required this.itemId,
    this.initialItem,
  });

  final String itemId;
  final LostFoundItem? initialItem;

  Future<void> _openChat(
    BuildContext context,
    WidgetRef ref,
    LostFoundItem item,
  ) async {
    final isFound = item.type.toUpperCase() == 'FOUND';

    try {
      if (isFound && item.status.toUpperCase() == 'OPEN') {
        await ref.read(lostFoundRepositoryProvider).startClaim(itemId);
        ref.invalidate(lostFoundDetailProvider(itemId));
        ref.invalidate(lostFoundListProvider);
      }

      if (!context.mounted) return;

      await Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => LostFoundChatPage(itemId: itemId)),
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

    if (initialItem != null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.lostFoundDetailTitle)),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: _DetailBody(
                item: initialItem!,
                onOpenChat: () => _openChat(context, ref, initialItem!),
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
                onOpenChat: () => _openChat(context, ref, item),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailBody extends StatelessWidget {
  const _DetailBody({required this.item, required this.onOpenChat});

  final LostFoundItem item;
  final VoidCallback onOpenChat;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;

    final isLost = item.type.toUpperCase() == 'LOST';

    final typeLabel =
        isLost ? l10n.lostFoundTypeLost : l10n.lostFoundTypeFound;

    final statusLabel = switch (item.status.toUpperCase()) {
      'OPEN' => l10n.lostFoundStatusOpen,
      'MATCHED' => l10n.lostFoundStatusMatched,
      'CLAIMED' => l10n.lostFoundStatusClaimed,
      'ARCHIVED' => l10n.lostFoundStatusArchived,
      _ => item.status,
    };

    final buttonLabel = isLost
        ? l10n.lostFoundMessageReporter
        : item.status.toUpperCase() == 'OPEN'
            ? l10n.lostFoundClaimAndMessage
            : l10n.lostFoundOpenConversation;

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
        Text('$typeLabel • $statusLabel'),
        const SizedBox(height: 12),
        Text(item.description),
        const SizedBox(height: 12),
        Text('${l10n.lostFoundLocationLabel}: ${item.location}'),
        if (item.reporterName != null)
          Text('${l10n.lostFoundReportedByLabel}: ${item.reporterName}'),
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: onOpenChat,
          icon: const Icon(Icons.chat_outlined),
          label: Text(buttonLabel),
        ),
      ],
    );
  }
}