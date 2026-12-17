import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/error_localizer.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/iddir_repository.dart';
import '../../data/models/iddir.dart';
import '../providers/iddir_provider.dart';

class IddirDetailPage extends ConsumerWidget {
  const IddirDetailPage({
    super.key,
    required this.iddirId,
    this.initialIddir,
  });

  final String iddirId;
  final Iddir? initialIddir;

  Future<void> _join(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(iddirRepositoryProvider).requestToJoin(iddirId);
      ref.invalidate(iddirDetailProvider(iddirId));
      ref.invalidate(iddirListProvider);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).iddirJoinRequested),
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
    final iddirAsync = ref.watch(iddirDetailProvider(iddirId));
    final claimsAsync = ref.watch(iddirClaimsProvider(iddirId));
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.iddirDetailTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: iddirAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) {
                final msg = error is AppException
                    ? AppErrorLocalizer.messageForException(l10n, error)
                    : l10n.errUnknown;
                return Center(child: Text(msg));
              },
              data: (iddir) {
                final canJoin = iddir.myStatus == null ||
                    iddir.myStatus == 'REJECTED';

                return RefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(iddirDetailProvider(iddirId));
                    ref.invalidate(iddirClaimsProvider(iddirId));
                    await ref.read(iddirDetailProvider(iddirId).future);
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
                                iddir.name,
                                style: textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '${l10n.equbStatusLabel}: ${iddir.status}',
                                style: textTheme.bodyMedium,
                              ),
                              const SizedBox(height: 16),
                              _Row(
                                label: l10n.iddirMonthlyDue,
                                value:
                                    '${iddir.currency} ${iddir.monthlyDue}',
                              ),
                              _Row(
                                label: l10n.iddirMembers,
                                value: '${iddir.membersCount}',
                              ),
                              if (iddir.leaderName != null)
                                _Row(
                                  label: 'Leader',
                                  value: iddir.leaderName!,
                                ),
                              if (iddir.myStatus != null)
                                _Row(
                                  label: l10n.iddirMyStatus,
                                  value: iddir.myStatus!,
                                ),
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

                      Text(
                        l10n.iddirClaimsTitle,
                        style: textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                      claimsAsync.when(
                        loading: () => const Center(
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        error: (error, _) => Text(
                          '${l10n.iddirClaimsError}: $error',
                          style: TextStyle(color: colorScheme.error),
                        ),
                        data: (claims) {
                          if (claims.isEmpty) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: Text(l10n.noIddirClaims),
                            );
                          }
                          return Column(
                            children: claims
                                .map((c) => _ClaimCard(claim: c))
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

class _ClaimCard extends StatelessWidget {
  const _ClaimCard({required this.claim});

  final IddirClaim claim;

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
                  claim.type.replaceAll('_', ' '),
                  style: textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(claim.status, style: textTheme.bodySmall),
              ],
            ),
            const SizedBox(height: 8),
            Text('Requested: ${claim.amountRequested}'),
            if (claim.amountApproved != null)
              Text('Approved: ${claim.amountApproved}'),
            if (claim.reason?.isNotEmpty ?? false)
              Text('Reason: ${claim.reason}'),
            if (claim.claimantName != null)
              Text('Claimant: ${claim.claimantName}'),
          ],
        ),
      ),
    );
  }
}