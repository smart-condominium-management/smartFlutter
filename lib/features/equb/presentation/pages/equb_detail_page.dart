import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/error_localizer.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/equb_repository.dart';
import '../../data/models/equb.dart';
import '../providers/equb_provider.dart';

class EqubDetailPage extends ConsumerWidget {
  const EqubDetailPage({super.key, required this.equbId, this.initialEqub});

  final String equbId;
  final Equb? initialEqub;

  Future<void> _join(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(equbRepositoryProvider).requestToJoin(equbId);

      ref.invalidate(equbDetailProvider(equbId));
      ref.invalidate(equbListProvider);

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).equbJoinRequested),
          backgroundColor: Colors.green,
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

    // Use the Equb received from the list immediately.
    // Fetch from the backend only when no initial Equb is available.
    final equbAsync = initialEqub != null
        ? AsyncValue.data(initialEqub!)
        : ref.watch(equbDetailProvider(equbId));

    final roundsAsync = ref.watch(equbRoundsProvider(equbId));
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.equbDetailTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: equbAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) {
                final msg = error is AppException
                    ? AppErrorLocalizer.messageForException(l10n, error)
                    : l10n.errUnknown;

                return Center(child: Text(msg));
              },
              data: (equb) {
                final canJoin =
                    equb.status == 'OPEN' &&
                    (equb.myStatus == null || equb.myStatus == 'REJECTED');

                return RefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(equbDetailProvider(equbId));
                    ref.invalidate(equbRoundsProvider(equbId));

                    await ref.read(equbRoundsProvider(equbId).future);

                    if (initialEqub == null) {
                      await ref.read(equbDetailProvider(equbId).future);
                    }
                  },
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(20),
                    children: [
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                equb.name,
                                style: textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '${l10n.equbStatusLabel}: ${equb.status}',
                                style: textTheme.bodyMedium,
                              ),
                              const SizedBox(height: 16),
                              _Row(
                                label: l10n.amount,
                                value: '${equb.currency} ${equb.amount}',
                              ),
                              _Row(
                                label: 'Cycle (days)',
                                value: '${equb.cycleDays}',
                              ),
                              _Row(
                                label: 'Members',
                                value:
                                    '${equb.membersCount} / ${equb.maxMembers} (min ${equb.minMembers})',
                              ),
                              if (equb.myStatus != null)
                                _Row(label: 'My status', value: equb.myStatus!),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (canJoin) ...[
                        FilledButton.icon(
                          onPressed: () => _join(context, ref),
                          icon: const Icon(Icons.group_add_outlined),
                          label: Text(l10n.equbJoinRequest),
                        ),
                        const SizedBox(height: 24),
                      ],
                      Text(l10n.equbRoundsTitle, style: textTheme.titleLarge),
                      const SizedBox(height: 12),
                      roundsAsync.when(
                        loading: () => const Center(
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        error: (error, _) => Text(
                          '${l10n.equbRoundsError}: $error',
                          style: TextStyle(color: colorScheme.error),
                        ),
                        data: (rounds) {
                          if (rounds.isEmpty) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: Text(l10n.noEqubRounds),
                            );
                          }

                          return Column(
                            children: rounds
                                .map((r) => _RoundCard(round: r))
                                .toList(),
                          );
                        },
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

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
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
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoundCard extends StatelessWidget {
  const _RoundCard({required this.round});

  final EqubRound round;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Round ${round.roundNo}',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Text(round.status, style: textTheme.bodySmall),
              ],
            ),
            const SizedBox(height: 8),
            if (round.dueDate != null) Text('Due: ${round.dueDate}'),
            Text('Paid: ${round.contributionsPaid}'),
            Text('Candidates: ${round.candidateCount}'),
            if (round.winnerName != null)
              Text(
                'Winner: ${round.winnerName}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            if (round.payoutAmount != null)
              Text('Payout: ${round.payoutAmount}'),
          ],
        ),
      ),
    );
  }
}
