import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/announcement_repository.dart';
import '../../data/models/announcement.dart';

class AnnouncementDetailPage extends ConsumerStatefulWidget {
  const AnnouncementDetailPage({
    super.key,
    required this.announcement,
  });

  final Announcement announcement;

  @override
  ConsumerState<AnnouncementDetailPage> createState() =>
      _AnnouncementDetailPageState();
}

class _AnnouncementDetailPageState
    extends ConsumerState<AnnouncementDetailPage> {
  @override
  void initState() {
    super.initState();
    _markAsRead();
  }

  Future<void> _markAsRead() async {
    try {
      await ref
          .read(announcementRepositoryProvider)
          .markAsRead(widget.announcement.id);
    } catch (_) {
      // Reading the announcement should still work if this request fails.
    }
  }

  @override
  Widget build(BuildContext context) {
    final announcement = widget.announcement;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final isUrgent = announcement.type == 'EMERGENCY';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Announcement Details'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Chip(
                        avatar: const Icon(Icons.campaign_outlined, size: 16),
                        label: Text(
                          announcement.type.replaceAll('_', ' '),
                        ),
                      ),
                      if (announcement.isPinned)
                        const Chip(
                          avatar: Icon(Icons.push_pin, size: 16),
                          label: Text('Pinned'),
                        ),
                    ],
                  ),

                  if (isUrgent) ...[
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: colorScheme.errorContainer,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.warning_amber_rounded,
                            color: colorScheme.onErrorContainer,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Emergency announcement',
                              style: textTheme.titleSmall?.copyWith(
                                color: colorScheme.onErrorContainer,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  const SizedBox(height: 20),

                  Text(
                    announcement.title,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  if (announcement.fallbackUsed)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colorScheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        'This announcement is displayed in a fallback language.',
                        style: textTheme.bodySmall,
                      ),
                    ),

                  if (announcement.fallbackUsed)
                    const SizedBox(height: 16),

                  Text(
                    announcement.body,
                    style: textTheme.bodyLarge?.copyWith(height: 1.6),
                  ),

                  if (announcement.summary.isNotEmpty) ...[
                    const SizedBox(height: 28),
                    Text(
                      'Summary',
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...announcement.summary.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.circle,
                              size: 8,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                item,
                                style: textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],

                  const SizedBox(height: 28),
                  const Divider(),
                  const SizedBox(height: 12),

                  _InfoRow(
                    label: 'Original language',
                    value: announcement.originalLang,
                  ),

                  _InfoRow(
                    label: 'Displayed language',
                    value: announcement.language,
                  ),

                  _InfoRow(
                    label: 'Available languages',
                    value: announcement.availableLanguages.join(', '),
                  ),

                  if (announcement.publishedAt != null)
                    _InfoRow(
                      label: 'Published',
                      value: _formatDate(announcement.publishedAt!),
                    ),

                  if (announcement.createdAt != null)
                    _InfoRow(
                      label: 'Created',
                      value: _formatDate(announcement.createdAt!),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final addisAbabaTime = date.toUtc().add(
      const Duration(hours: 3),
    );

    final day = addisAbabaTime.day.toString().padLeft(2, '0');
    final month = addisAbabaTime.month.toString().padLeft(2, '0');
    final year = addisAbabaTime.year;
    final hour = addisAbabaTime.hour.toString().padLeft(2, '0');
    final minute = addisAbabaTime.minute.toString().padLeft(2, '0');

    return '$day/$month/$year at $hour:$minute';
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium,
          ),
          const SizedBox(height: 4),
          Text(
            value.isEmpty ? 'Not available' : value,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}