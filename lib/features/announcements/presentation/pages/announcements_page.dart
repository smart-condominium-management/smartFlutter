import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/route_names.dart';
import '../../data/models/announcement.dart';
import '../providers/announcement_provider.dart';

class AnnouncementsPage extends ConsumerWidget {
  const AnnouncementsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final announcementsAsync = ref.watch(announcementsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Announcements'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: announcementsAsync.when(
              loading: () => const Center(
                child: CircularProgressIndicator(),
              ),
              error: (error, stackTrace) => _ErrorView(
                error: error.toString(),
                onRetry: () {
                  ref.invalidate(announcementsProvider);
                },
              ),
              data: (announcements) {
                if (announcements.isEmpty) {
                  return const _EmptyView();
                }

                final pinned = announcements
                    .where((item) => item.isPinned)
                    .toList();

                final regular = announcements
                    .where((item) => !item.isPinned)
                    .toList();

                final sortedAnnouncements = [...pinned, ...regular];

                return RefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(announcementsProvider);
                    await ref.read(announcementsProvider.future);
                  },
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      Text(
                        'Latest updates from your condominium',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      ...sortedAnnouncements.map(
                        (announcement) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _AnnouncementCard(
                            announcement: announcement,
                            onTap: () {
                              context.pushNamed(
                                RouteNames.announcementDetail,
                                pathParameters: {
                                  'id': announcement.id,
                                },
                                extra: announcement,
                              );
                            },
                          ),
                        ),
                      ),
                    ],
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

class _AnnouncementCard extends StatelessWidget {
  const _AnnouncementCard({
    required this.announcement,
    required this.onTap,
  });

  final Announcement announcement;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final isUrgent = announcement.type == 'EMERGENCY';

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _TypeBadge(type: announcement.type),
                  if (announcement.isPinned)
                    const Chip(
                      avatar: Icon(Icons.push_pin, size: 16),
                      label: Text('Pinned'),
                    ),
                  if (isUrgent)
                    Chip(
                      avatar: Icon(
                        Icons.warning_amber_rounded,
                        color: colorScheme.onError,
                        size: 16,
                      ),
                      label: const Text('Urgent'),
                      backgroundColor: colorScheme.error,
                      labelStyle: TextStyle(
                        color: colorScheme.onError,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                announcement.title,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                announcement.body,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium,
              ),
              if (announcement.summary.isNotEmpty) ...[
                const Divider(height: 24),
                Text(
                  'Summary',
                  style: textTheme.titleSmall,
                ),
                const SizedBox(height: 6),
                ...announcement.summary.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('•  '),
                        Expanded(child: Text(item)),
                      ],
                    ),
                  ),
                ),
              ],
              if (announcement.publishedAt != null) ...[
                const SizedBox(height: 12),
                Text(
                  _formatDate(announcement.publishedAt!),
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Read more',
                    style: textTheme.labelLarge?.copyWith(
                      color: colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward,
                    size: 16,
                    color: colorScheme.primary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final addisAbabaTime = date.toUtc().add(
      const Duration(hours: 3),
    );

    return '${addisAbabaTime.day.toString().padLeft(2, '0')}/'
        '${addisAbabaTime.month.toString().padLeft(2, '0')}/'
        '${addisAbabaTime.year}';
  }
}

class _TypeBadge extends StatelessWidget {
  const _TypeBadge({required this.type});

  final String type;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final label = type.replaceAll('_', ' ');

    return Chip(
      avatar: const Icon(Icons.campaign_outlined, size: 16),
      label: Text(label),
      backgroundColor: colorScheme.secondaryContainer,
      side: BorderSide.none,
    );
  }
}

class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.notifications_none_outlined,
              size: 64,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              'No announcements yet',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            const Text(
              'New condominium announcements will appear here.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({
    required this.error,
    required this.onRetry,
  });

  final String error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: 48,
              color: colorScheme.error,
            ),
            const SizedBox(height: 12),
            Text(
              'Unable to load announcements',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              error,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}