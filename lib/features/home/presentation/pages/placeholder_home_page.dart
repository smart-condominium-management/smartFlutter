import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/route_names.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../../features/authentication/presentation/providers/auth_user_provider.dart';
import '../../../../features/announcements/data/models/announcement.dart';
import '../../../../features/announcements/presentation/providers/announcement_provider.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../l10n/l10n.dart';
import '../providers/home_provider.dart';

class PlaceholderHomePage extends ConsumerWidget {
  const PlaceholderHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final user = ref.watch(authUserProvider);
    final balanceAsync = ref.watch(residentBalanceProvider);
    final activeLocale = ref.watch(localeProvider);
    final activeThemeMode = ref.watch(themeModeProvider);

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.homeTitle),
        actions: [
          // Language selector
          PopupMenuButton<Locale>(
            tooltip: l10n.language,
            icon: const Icon(Icons.language),
            onSelected: (locale) {
              ref.read(localeProvider.notifier).setLocale(locale);
            },
            itemBuilder: (context) {
              return AppLocaleConfig.supportedLocales.map((locale) {
                final isSelected =
                    activeLocale.languageCode == locale.languageCode;

                return PopupMenuItem<Locale>(
                  value: locale,
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(AppLocaleConfig.displayNameFor(locale)),
                      ),
                      if (isSelected) const Icon(Icons.check, size: 18),
                    ],
                  ),
                );
              }).toList();
            },
          ),

          // Theme selector
          PopupMenuButton<ThemeMode>(
            tooltip: l10n.theme,
            icon: Icon(
              activeThemeMode == ThemeMode.dark
                  ? Icons.dark_mode
                  : activeThemeMode == ThemeMode.light
                  ? Icons.light_mode
                  : Icons.brightness_auto,
            ),
            onSelected: (mode) {
              ref.read(themeModeProvider.notifier).setThemeMode(mode);
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: ThemeMode.system,
                child: Row(
                  children: [
                    const Icon(Icons.brightness_auto_outlined),
                    const SizedBox(width: 12),
                    const Text('System'),
                    const Spacer(),
                    if (activeThemeMode == ThemeMode.system)
                      const Icon(Icons.check, size: 18),
                  ],
                ),
              ),
              PopupMenuItem(
                value: ThemeMode.light,
                child: Row(
                  children: [
                    const Icon(Icons.light_mode_outlined),
                    const SizedBox(width: 12),
                    const Text('Light'),
                    const Spacer(),
                    if (activeThemeMode == ThemeMode.light)
                      const Icon(Icons.check, size: 18),
                  ],
                ),
              ),
              PopupMenuItem(
                value: ThemeMode.dark,
                child: Row(
                  children: [
                    const Icon(Icons.dark_mode_outlined),
                    const SizedBox(width: 12),
                    const Text('Dark'),
                    const Spacer(),
                    if (activeThemeMode == ThemeMode.dark)
                      const Icon(Icons.check, size: 18),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(width: 8),
        ],
      ),

      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Welcome section
                  Text(
                    user == null
                        ? l10n.welcome
                        : '${l10n.welcomeBack}, ${user.fullName}',
                    style: textTheme.headlineSmall,
                  ),

                  if (user != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      '${user.condo.name} • ${user.unit.label}',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],

                  const SizedBox(height: 20),

                  // Latest announcements
                  const _LatestAnnouncementsSection(),

                  const SizedBox(height: 20),

                  // Balance section
                  balanceAsync.when(
                    loading: () => const Card(
                      child: Padding(
                        padding: EdgeInsets.all(32),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    ),

                    error: (error, stackTrace) => Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.outstandingBalance,
                              style: textTheme.titleMedium,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              error.toString(),
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.error,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Align(
                              alignment: Alignment.centerRight,
                              child: FilledButton.icon(
                                onPressed: () {
                                  ref.invalidate(residentBalanceProvider);
                                },
                                icon: const Icon(Icons.refresh),
                                label: Text(l10n.retry),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    data: (balance) => Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Outstanding balance card
                        Card(
                          color: colorScheme.primaryContainer,
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.account_balance_wallet_outlined,
                                  size: 30,
                                  color: colorScheme.onPrimaryContainer,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  l10n.outstandingBalance,
                                  style: textTheme.titleMedium?.copyWith(
                                    color: colorScheme.onPrimaryContainer,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '${balance.currency} ${balance.outstandingBalance}',
                                  style: textTheme.headlineMedium?.copyWith(
                                    color: colorScheme.onPrimaryContainer,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Treasury account
                        _TreasuryCard(
                          bankNameLabel: l10n.bankName,
                          accountNumberLabel: l10n.accountNumber,
                          accountNameLabel: l10n.accountName,
                          title: l10n.treasuryAccount,
                          bankName: balance.treasuryAccount.bankName,
                          accountNumber: balance.treasuryAccount.accountNumber,
                          accountName: balance.treasuryAccount.accountName,
                        ),

                        const SizedBox(height: 16),

                        // Open charges
                        _ChargesCard(
                          title: l10n.openCharges,
                          emptyMessage: l10n.noOpenCharges,
                          chargeTypeLabel: l10n.chargeType,
                          periodLabel: l10n.period,
                          amountLabel: l10n.amount,
                          paidAmountLabel: l10n.paidAmount,
                          statusLabel: l10n.paymentStatus,
                          currency: balance.currency,
                          charges: balance.openCharges,
                          getChargeTypeName: (type) {
                            switch (type) {
                              case 'GUARD_FEE':
                                return l10n.guardFee;
                              case 'SERVICE_CHARGE':
                                return l10n.serviceCharge;
                              case 'IDDIR_DUE':
                                return l10n.iddirDue;
                              default:
                                return type;
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Latest announcements section
class _LatestAnnouncementsSection extends ConsumerWidget {
  const _LatestAnnouncementsSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final announcementsAsync = ref.watch(announcementsProvider);
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section heading
            Row(
              children: [
                const Icon(Icons.campaign_outlined),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(l10n.announcements, style: textTheme.titleMedium),
                ),
                TextButton(
                  onPressed: () {
                    context.push(RouteNames.announcementsPath);
                  },
                  child: const Text('View all'),
                ),
              ],
            ),

            const Divider(height: 24),

            // Announcement data
            announcementsAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.all(20),
                child: Center(child: CircularProgressIndicator()),
              ),

              error: (error, stackTrace) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Unable to load announcements.'),
                  const SizedBox(height: 10),
                  TextButton.icon(
                    onPressed: () {
                      ref.invalidate(announcementsProvider);
                    },
                    icon: const Icon(Icons.refresh),
                    label: Text(l10n.retry),
                  ),
                ],
              ),

              data: (announcements) {
                if (announcements.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Center(child: Text(l10n.noAnnouncementsMessage)),
                  );
                }

                // Pinned announcements first, then newest.
                final sortedAnnouncements = List<Announcement>.from(
                  announcements,
                );

                sortedAnnouncements.sort((a, b) {
                  if (a.isPinned != b.isPinned) {
                    return a.isPinned ? -1 : 1;
                  }

                  final dateA = a.publishedAt ?? a.createdAt ?? DateTime(2000);

                  final dateB = b.publishedAt ?? b.createdAt ?? DateTime(2000);

                  return dateB.compareTo(dateA);
                });

                // Display only three announcements.
                final latestAnnouncements = sortedAnnouncements
                    .take(3)
                    .toList();

                return Column(
                  children: latestAnnouncements.map((announcement) {
                    final date =
                        announcement.publishedAt ?? announcement.createdAt;

                    final description = announcement.summary.isNotEmpty
                        ? announcement.summary.first
                        : announcement.body;

                    return InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        context.pushNamed(
                          RouteNames.announcementDetail,
                          pathParameters: {'id': announcement.id},
                          extra: announcement,
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              announcement.type == 'EMERGENCY'
                                  ? Icons.warning_amber_rounded
                                  : Icons.notifications_active_outlined,
                              color: announcement.type == 'EMERGENCY'
                                  ? colorScheme.error
                                  : colorScheme.primary,
                              size: 26,
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          announcement.title,
                                          style: textTheme.titleSmall?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),

                                      if (announcement.isPinned) ...[
                                        const SizedBox(width: 6),
                                        Icon(
                                          Icons.push_pin,
                                          size: 16,
                                          color: colorScheme.primary,
                                        ),
                                      ],
                                    ],
                                  ),

                                  const SizedBox(height: 5),

                                  Text(
                                    description,
                                    style: textTheme.bodySmall?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),

                                  if (date != null) ...[
                                    const SizedBox(height: 6),
                                    Text(
                                      _formatAnnouncementDate(date),
                                      style: textTheme.labelSmall?.copyWith(
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),

                            const SizedBox(width: 8),

                            Icon(
                              Icons.chevron_right,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Format announcement date
String _formatAnnouncementDate(DateTime date) {
  final localDate = date.toLocal();

  final day = localDate.day.toString().padLeft(2, '0');
  final month = localDate.month.toString().padLeft(2, '0');
  final year = localDate.year;

  return '$day/$month/$year';
}

// Treasury account card
class _TreasuryCard extends StatelessWidget {
  const _TreasuryCard({
    required this.title,
    required this.bankNameLabel,
    required this.accountNumberLabel,
    required this.accountNameLabel,
    required this.bankName,
    required this.accountNumber,
    required this.accountName,
  });

  final String title;
  final String bankNameLabel;
  final String accountNumberLabel;
  final String accountNameLabel;
  final String bankName;
  final String accountNumber;
  final String accountName;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.account_balance_outlined),
                const SizedBox(width: 10),
                Expanded(child: Text(title, style: textTheme.titleMedium)),
              ],
            ),
            const Divider(height: 28),
            _DetailRow(label: bankNameLabel, value: bankName),
            _DetailRow(label: accountNumberLabel, value: accountNumber),
            _DetailRow(label: accountNameLabel, value: accountName),
          ],
        ),
      ),
    );
  }
}

// Open charges card
class _ChargesCard extends StatelessWidget {
  const _ChargesCard({
    required this.title,
    required this.emptyMessage,
    required this.chargeTypeLabel,
    required this.periodLabel,
    required this.amountLabel,
    required this.paidAmountLabel,
    required this.statusLabel,
    required this.currency,
    required this.charges,
    required this.getChargeTypeName,
  });

  final String title;
  final String emptyMessage;
  final String chargeTypeLabel;
  final String periodLabel;
  final String amountLabel;
  final String paidAmountLabel;
  final String statusLabel;
  final String currency;
  final List<dynamic> charges;
  final String Function(String type) getChargeTypeName;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.receipt_long_outlined),
                const SizedBox(width: 10),
                Expanded(child: Text(title, style: textTheme.titleMedium)),
                Text('${charges.length}'),
              ],
            ),
            const Divider(height: 28),

            if (charges.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(emptyMessage),
              )
            else
              ...charges.map(
                (charge) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        getChargeTypeName(charge.type),
                        style: textTheme.titleSmall,
                      ),
                      const SizedBox(height: 8),
                      _DetailRow(label: periodLabel, value: charge.period),
                      _DetailRow(
                        label: amountLabel,
                        value: '$currency ${charge.amount}',
                      ),
                      _DetailRow(
                        label: paidAmountLabel,
                        value: '$currency ${charge.paidAmount}',
                      ),
                      _DetailRow(label: statusLabel, value: charge.status),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// Reusable detail row
class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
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
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
