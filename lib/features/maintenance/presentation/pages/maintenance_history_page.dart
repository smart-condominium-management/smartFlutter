import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/route_names.dart';
import '../../data/models/maintenance_report.dart';
import '../providers/maintenance_provider.dart';

class MaintenanceHistoryPage extends ConsumerWidget {
  const MaintenanceHistoryPage({super.key});

  void _openSubmissionPage(BuildContext context) {
    context.push(RouteNames.maintenanceSubmissionPath);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reportsAsync = ref.watch(maintenanceHistoryProvider);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final isAmharic = Localizations.localeOf(context).languageCode == 'am';

    String tr(String english, String amharic) {
      return isAmharic ? amharic : english;
    }

    return Scaffold(
      appBar: AppBar(title: Text(tr('Maintenance Reports', 'የጥገና ሪፖርቶች'))),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openSubmissionPage(context),
        icon: const Icon(Icons.add),
        label: Text(tr('New Report', 'አዲስ ሪፖርት')),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: reportsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) => Center(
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
                        tr(
                          'Unable to load maintenance reports.',
                          'የጥገና ሪፖርቶችን መጫን አልተቻለም።',
                        ),
                        textAlign: TextAlign.center,
                        style: textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: () {
                          ref.invalidate(maintenanceHistoryProvider);
                        },
                        icon: const Icon(Icons.refresh),
                        label: Text(tr('Try Again', 'እንደገና ይሞክሩ')),
                      ),
                    ],
                  ),
                ),
              ),
              data: (reports) {
                if (reports.isEmpty) {
                  return RefreshIndicator(
                    onRefresh: () async {
                      ref.invalidate(maintenanceHistoryProvider);
                      await ref.read(maintenanceHistoryProvider.future);
                    },
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        const SizedBox(height: 120),
                        Icon(
                          Icons.build_outlined,
                          size: 56,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 16),
                        Center(
                          child: Text(
                            tr(
                              'No maintenance reports yet.',
                              'እስካሁን ምንም የጥገና ሪፖርት የለም።',
                            ),
                            style: textTheme.titleMedium,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Center(
                          child: Text(
                            tr(
                              'Your submitted reports will appear here.',
                              'ያስገቧቸው ሪፖርቶች እዚህ ይታያሉ።',
                            ),
                            textAlign: TextAlign.center,
                            style: textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(maintenanceHistoryProvider);
                    await ref.read(maintenanceHistoryProvider.future);
                  },
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
                    itemCount: reports.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      return _MaintenanceReportCard(
                        report: reports[index],
                        isAmharic: isAmharic,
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

class _MaintenanceReportCard extends StatelessWidget {
  const _MaintenanceReportCard({required this.report, required this.isAmharic});

  final MaintenanceReport report;
  final bool isAmharic;

  String _tr(String english, String amharic) {
    return isAmharic ? amharic : english;
  }

  String _translateStatus(String value) {
    switch (value.toUpperCase()) {
      case 'REPORTED':
        return _tr('Reported', 'ሪፖርት ተደርጓል');
      case 'ASSIGNED':
        return _tr('Assigned', 'ተመድቧል');
      case 'IN_PROGRESS':
        return _tr('In Progress', 'በሂደት ላይ');
      case 'RESOLVED':
        return _tr('Resolved', 'ተፈትቷል');
      case 'CLOSED':
        return _tr('Closed', 'ተዘግቷል');
      default:
        return value.replaceAll('_', ' ');
    }
  }

  String _translatePriority(String value) {
    switch (value.toUpperCase()) {
      case 'URGENT':
        return _tr('Urgent', 'አስቸኳይ');
      case 'HIGH':
        return _tr('High', 'ከፍተኛ');
      case 'MEDIUM':
        return _tr('Medium', 'መካከለኛ');
      case 'LOW':
        return _tr('Low', 'ዝቅተኛ');
      default:
        return value;
    }
  }

  String _translateCategory(String value) {
    switch (value.toUpperCase()) {
      case 'PLUMBING':
        return _tr('Plumbing', 'የውሃ ቧንቧ ጥገና');
      case 'ELECTRICAL':
        return _tr('Electrical', 'የኤሌክትሪክ ጥገና');
      case 'CLEANING':
        return _tr('Cleaning', 'ጽዳት');
      case 'SECURITY':
        return _tr('Security', 'ደህንነት');
      case 'STRUCTURAL':
        return _tr('Structural', 'የህንፃ መዋቅር');
      case 'ELEVATOR':
        return _tr('Elevator', 'ሊፍት');
      case 'OTHER':
        return _tr('Other', 'ሌላ');
      default:
        return value.replaceAll('_', ' ');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final status = report.status.toUpperCase();
    final priority = report.priority?.toUpperCase();

    final statusColor = switch (status) {
      'REPORTED' => Colors.blue,
      'ASSIGNED' => Colors.deepPurple,
      'IN_PROGRESS' => Colors.orange,
      'RESOLVED' => Colors.green,
      'CLOSED' => Colors.grey,
      _ => colorScheme.outline,
    };

    final priorityColor = switch (priority) {
      'URGENT' || 'HIGH' => colorScheme.error,
      'MEDIUM' => Colors.orange,
      'LOW' => Colors.green,
      _ => colorScheme.onSurfaceVariant,
    };

    final category = report.category ?? report.aiCategory ?? 'OTHER';

    final needsReview = report.triageStatus?.toUpperCase() == 'FALLBACK';

    final createdAt = report.createdAt;
    final addisDate = createdAt?.toUtc().add(const Duration(hours: 3));

    final date = addisDate == null
        ? '—'
        : '${addisDate.year}-'
              '${addisDate.month.toString().padLeft(2, '0')}-'
              '${addisDate.day.toString().padLeft(2, '0')} '
              '${addisDate.hour.toString().padLeft(2, '0')}:'
              '${addisDate.minute.toString().padLeft(2, '0')}';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.build_outlined),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    report.title,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                _StatusChip(
                  label: _translateStatus(status),
                  color: statusColor,
                ),
              ],
            ),
            if (report.description?.isNotEmpty ?? false) ...[
              const SizedBox(height: 12),
              Text(report.description!, style: textTheme.bodyMedium),
            ],
            const Divider(height: 24),
            _DetailRow(
              label: _tr('Category', 'ምድብ'),
              value: _translateCategory(category),
            ),
            if (priority != null)
              _DetailRow(
                label: _tr('Priority', 'ቅድሚያ'),
                value: _translatePriority(priority),
                valueColor: priorityColor,
              ),
            _DetailRow(label: _tr('Submitted', 'የቀረበበት ቀን'), value: date),
            if (needsReview) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(
                    Icons.info_outline,
                    size: 18,
                    color: Colors.orange,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _tr('Under review', 'በግምገማ ላይ ነው'),
                      style: textTheme.bodySmall?.copyWith(
                        color: Colors.orange,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
            if (report.photoUrl?.isNotEmpty ?? false) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  report.photoUrl!,
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const SizedBox.shrink(),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value, this.valueColor});

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: textTheme.bodyMedium?.copyWith(
                color: valueColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
