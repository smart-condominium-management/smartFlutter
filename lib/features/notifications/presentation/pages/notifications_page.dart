import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/error_localizer.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/notification_item.dart';
import '../../data/notification_repository.dart';
import '../providers/notification_provider.dart';

class NotificationsPage extends ConsumerWidget {
  const NotificationsPage({super.key});

  Future<void> _markAllAsRead(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(notificationRepositoryProvider).markAllAsRead();
      ref.invalidate(notificationsProvider);
    } catch (error) {
      if (!context.mounted) return;
      final l10n = AppLocalizations.of(context);
      final message = error is AppException
          ? AppErrorLocalizer.messageForException(l10n, error)
          : l10n.errUnknown;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  Future<void> _markOneAsRead(WidgetRef ref, NotificationItem item) async {
    if (item.isRead) return;
    try {
      await ref.read(notificationRepositoryProvider).markAsRead(item.id);
      ref.invalidate(notificationsProvider);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final notificationsAsync = ref.watch(notificationsProvider);
    final unreadCount = ref.watch(unreadNotificationCountProvider);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.notificationsTitle),
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: () => _markAllAsRead(context, ref),
              child: Text(l10n.markAllRead),
            ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: notificationsAsync.when(
              loading: () =>
                  const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) {
                final message = error is AppException
                    ? AppErrorLocalizer.messageForException(l10n, error)
                    : l10n.errUnknown;
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 44,
                          color: colorScheme.error,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          l10n.notificationsError,
                          textAlign: TextAlign.center,
                          style: textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          message,
                          textAlign: TextAlign.center,
                          style: textTheme.bodySmall,
                        ),
                        const SizedBox(height: 16),
                        FilledButton.icon(
                          onPressed: () {
                            ref.invalidate(notificationsProvider);
                          },
                          icon: const Icon(Icons.refresh),
                          label: Text(l10n.retry),
                        ),
                      ],
                    ),
                  ),
                );
              },
              data: (items) {
                if (items.isEmpty) {
                  return RefreshIndicator(
                    onRefresh: () async {
                      ref.invalidate(notificationsProvider);
                      await ref.read(notificationsProvider.future);
                    },
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        const SizedBox(height: 140),
                        Icon(
                          Icons.notifications_none_outlined,
                          size: 56,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 16),
                        Center(
                          child: Text(
                            l10n.noNotifications,
                            style: textTheme.titleMedium,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(notificationsProvider);
                    await ref.read(notificationsProvider.future);
                  },
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(16),
                    itemCount: items.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return _NotificationCard(
                        item: item,
                        onTap: () => _markOneAsRead(ref, item),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.item,
    required this.onTap,
  });

  final NotificationItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final icon = _iconFor(item.type);
    final color = item.isRead
        ? colorScheme.onSurfaceVariant
        : colorScheme.primary;

    return Card(
      color: item.isRead
          ? null
          : colorScheme.primaryContainer.withValues(alpha: 0.35),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(icon, color: color, size: 26),
                  if (!item.isRead)
                    Positioned(
                      right: -2,
                      top: -2,
                      child: Container(
                        width: 9,
                        height: 9,
                        decoration: BoxDecoration(
                          color: colorScheme.error,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: item.isRead
                            ? FontWeight.w500
                            : FontWeight.bold,
                      ),
                    ),
                    if (item.body.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(item.body, style: textTheme.bodyMedium),
                    ],
                    if (item.createdAt != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        _formatDate(item.createdAt!),
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static IconData _iconFor(String type) {
    switch (type) {
      case 'PAYMENT_CREATED':
      case 'PAYMENT_APPROVED':
      case 'PAYMENT_REJECTED':
        return Icons.payments_outlined;
      case 'ANNOUNCEMENT_PUBLISHED':
        return Icons.campaign_outlined;
      case 'PROBLEM_CREATED':
      case 'PROBLEM_UPDATED':
        return Icons.build_outlined;
      case 'EQUB_JOIN_REQUESTED':
      case 'EQUB_JOIN_DECIDED':
      case 'EQUB_ROUND_DRAWN':
        return Icons.savings_outlined;
      case 'IDDIR_JOIN_REQUESTED':
      case 'IDDIR_CLAIM_UPDATED':
        return Icons.volunteer_activism_outlined;
      case 'LOST_FOUND_CREATED':
        return Icons.search_outlined;
      case 'ROOM_LISTING_CREATED':
        return Icons.home_work_outlined;
      case 'PROMOTION_PUBLISHED':
        return Icons.local_offer_outlined;
      default:
        return Icons.notifications_outlined;
    }
  }

  static String _formatDate(DateTime date) {
    final addis = date.toUtc().add(const Duration(hours: 3));
    final day = addis.day.toString().padLeft(2, '0');
    final month = addis.month.toString().padLeft(2, '0');
    final hour = addis.hour.toString().padLeft(2, '0');
    final minute = addis.minute.toString().padLeft(2, '0');
    return '$day/$month/${addis.year} $hour:$minute';
  }
}