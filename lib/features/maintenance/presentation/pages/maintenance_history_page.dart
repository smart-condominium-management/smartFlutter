import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/route_names.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/maintenance_report.dart';
import '../providers/maintenance_provider.dart';

class MaintenanceHistoryPage extends ConsumerWidget {
  const MaintenanceHistoryPage({super.key});

  void _openSubmissionPage(BuildContext context) {
    context.push(RouteNames.maintenanceSubmissionPath);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final reportsAsync = ref.watch(maintenanceHistoryProvider);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.maintenanceReportsTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openSubmissionPage(context),
        icon: const Icon(Icons.add),
        label: Text(l10n.maintenanceNewReport),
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
                        l10n.maintenanceLoadError,
                        textAlign: TextAlign.center,
                        style: textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: () {
                          ref.invalidate(maintenanceHistoryProvider);
                        },
                        icon: const Icon(Icons.refresh),
                        label: Text(l10n.retry),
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
                            l10n.maintenanceNoReports,
                            style: textTheme.titleMedium,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Center(
                          child: Text(
                            l10n.maintenanceNoReportsHint,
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
                      return _MaintenanceReportCard(report: reports[index]);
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
  const _MaintenanceReportCard({required this.report});

  final MaintenanceReport report;

  String _translateStatus(String value, AppLocalizations l10n) {
    switch (value.toUpperCase()) {
      case 'REPORTED':
        return l10n.maintenanceStatusReported;
      case 'ASSIGNED':
        return l10n.maintenanceStatusAssigned;
      case 'IN_PROGRESS':
        return l10n.maintenanceStatusInProgress;
      case 'RESOLVED':
        return l10n.maintenanceStatusResolved;
      case 'CLOSED':
        return l10n.maintenanceStatusClosed;
      default:
        return value.replaceAll('_', ' ');
    }
  }

  String _translatePriority(String value, AppLocalizations l10n) {
    switch (value.toUpperCase()) {
      case 'URGENT':
        return l10n.maintenancePriorityUrgent;
      case 'HIGH':
        return l10n.maintenancePriorityHigh;
      case 'MEDIUM':
        return l10n.maintenancePriorityMedium;
      case 'LOW':
        return l10n.maintenancePriorityLow;
      default:
        return value;
    }
  }

  String _translateCategory(String value, AppLocalizations l10n) {
    switch (value.toUpperCase()) {
      case 'PLUMBING':
        return l10n.maintenanceCategoryPlumbing;
      case 'ELECTRICAL':
        return l10n.maintenanceCategoryElectrical;
      case 'CLEANING':
        return l10n.maintenanceCategoryCleaning;
      case 'SECURITY':
        return l10n.maintenanceCategorySecurity;
      case 'STRUCTURAL':
        return l10n.maintenanceCategoryStructural;
      case 'ELEVATOR':
        return l10n.maintenanceCategoryElevator;
      case 'NOISE':
        return l10n.maintenanceCategoryNoise;
      case 'OTHER':
        return l10n.maintenanceCategoryOther;
      default:
        return value.replaceAll('_', ' ');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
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
                  label: _translateStatus(status, l10n),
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
              label: l10n.maintenanceCategory,
              value: _translateCategory(category, l10n),
            ),
            if (priority != null)
              _DetailRow(
                label: l10n.maintenancePriority,
                value: _translatePriority(priority, l10n),
                valueColor: priorityColor,
              ),
            _DetailRow(
              label: l10n.maintenanceSubmitted,
              value: date,
            ),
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
                      l10n.maintenanceUnderReview,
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