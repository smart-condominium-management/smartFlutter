
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_names.dart';
import '../../../../l10n/app_localizations.dart';
import '../providers/payment_provider.dart';

class PaymentHistoryPage extends ConsumerStatefulWidget {
  const PaymentHistoryPage({super.key});

  @override
  ConsumerState<PaymentHistoryPage> createState() =>
      _PaymentHistoryPageState();
}

class _PaymentHistoryPageState
    extends ConsumerState<PaymentHistoryPage> {
  String? _selectedStatus;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final paymentsAsync =
        ref.watch(filteredPaymentHistoryProvider(_selectedStatus));

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final filters = <String?, String>{
      null: l10n.allPayments,
      'PENDING': l10n.pending,
      'APPROVED': l10n.approved,
      'REJECTED': l10n.rejected,
    };

    return Scaffold(
      appBar: AppBar(
  title: Text(l10n.paymentHistoryTitle),
  actions: [
    IconButton(
      tooltip: l10n.submitPayment,
      icon: const Icon(Icons.add_card),
      onPressed: () {
        context.push(RouteNames.paymentSubmissionPath);
      },
    ),
  ],
),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: filters.entries.map((entry) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(entry.value),
                            selected: _selectedStatus == entry.key,
                            onSelected: (_) {
                              setState(() {
                                _selectedStatus = entry.key;
                              });
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                Expanded(
                  child: paymentsAsync.when(
                    loading: () => const Center(
                      child: CircularProgressIndicator(),
                    ),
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
                              l10n.paymentHistoryError,
                              textAlign: TextAlign.center,
                              style: textTheme.titleMedium,
                            ),
                            const SizedBox(height: 12),
                            FilledButton.icon(
                              onPressed: () {
                                ref.invalidate(
                                  filteredPaymentHistoryProvider(
                                    _selectedStatus,
                                  ),
                                );
                              },
                              icon: const Icon(Icons.refresh),
                              label: Text(l10n.retry),
                            ),
                          ],
                        ),
                      ),
                    ),
                    data: (payments) {
                      if (payments.isEmpty) {
                        return RefreshIndicator(
                          onRefresh: () async {
                            await ref.read(
                              filteredPaymentHistoryProvider(
                                _selectedStatus,
                              ).future,
                            );
                          },
                          child: ListView(
                            physics:
                                const AlwaysScrollableScrollPhysics(),
                            children: [
                              const SizedBox(height: 120),
                              Icon(
                                Icons.receipt_long_outlined,
                                size: 56,
                                color: colorScheme.onSurfaceVariant,
                              ),
                              const SizedBox(height: 16),
                              Center(
                                child: Text(
                                  l10n.noPayments,
                                  style: textTheme.titleMedium,
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      return RefreshIndicator(
                        onRefresh: () async {
                          await ref.read(
                            filteredPaymentHistoryProvider(
                              _selectedStatus,
                            ).future,
                          );
                        },
                        child: ListView.separated(
                          physics:
                              const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.all(16),
                          itemCount: payments.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final payment = payments[index];

                            final statusColor =
                                switch (payment.status.toUpperCase()) {
                              'APPROVED' => Colors.green,
                              'REJECTED' => colorScheme.error,
                              _ => Colors.orange,
                            };

                            final statusLabel =
                                switch (payment.status.toUpperCase()) {
                              'APPROVED' => l10n.approved,
                              'REJECTED' => l10n.rejected,
                              _ => l10n.pending,
                            };

                            final date = payment.createdAt
                                .toLocal()
                                .toString()
                                .split('.')
                                .first;

                            return Card(
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.receipt_long_outlined,
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Text(
                                            payment.referenceNumber,
                                            style: textTheme.titleMedium
                                                ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          padding:
                                              const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 5,
                                          ),
                                          decoration: BoxDecoration(
                                            color: statusColor.withValues(
                                              alpha: 0.12,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),
                                          child: Text(
                                            statusLabel,
                                            style: TextStyle(
                                              color: statusColor,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Divider(height: 24),
                                    _PaymentDetailRow(
                                      label: l10n.amount,
                                      value: 'ETB ${payment.amount}',
                                    ),
                                    _PaymentDetailRow(
                                      label: l10n.paymentMethod,
                                      value: payment.method,
                                    ),
                                    _PaymentDetailRow(
                                      label: l10n.paymentDate,
                                      value: date,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PaymentDetailRow extends StatelessWidget {
  const _PaymentDetailRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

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
                color: Theme.of(context)
                    .colorScheme
                    .onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: 12),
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
