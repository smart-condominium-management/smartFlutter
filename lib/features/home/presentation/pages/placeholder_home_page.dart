import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/theme_provider.dart';
import '../../../../core/router/route_names.dart';
import '../../../../features/authentication/presentation/providers/auth_user_provider.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../l10n/l10n.dart';
import '../providers/home_provider.dart';
import '../../../notifications/presentation/providers/notification_provider.dart';

class PlaceholderHomePage extends ConsumerWidget {
  const PlaceholderHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final user = ref.watch(authUserProvider);
        ref.watch(notificationSocketListenerProvider);
    final unreadCount = ref.watch(unreadNotificationCountProvider);
    final balanceAsync = ref.watch(residentBalanceProvider);
    final activeLocale = ref.watch(localeProvider);
    final activeThemeMode = ref.watch(themeModeProvider);

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.homeTitle),
        actions: [
          IconButton(
            tooltip: 'Payment History',
            icon: const Icon(Icons.receipt_long_outlined),
            onPressed: () {
              context.push(RouteNames.paymentHistoryPath);
            },
          ),
          IconButton(
            tooltip: 'Maintenance',
            icon: const Icon(Icons.build_outlined),
            onPressed: () {
              context.push(RouteNames.maintenanceHistoryPath);
            },
          ),
          IconButton(
            tooltip: 'Announcements',
            icon: const Icon(Icons.campaign_outlined),
            onPressed: () {
              context.push(RouteNames.announcementsPath);
            },
          ),
          IconButton(
            tooltip: l10n.notificationsTitle,
            icon: Badge(
              isLabelVisible: unreadCount > 0,
              label: Text(unreadCount > 99 ? '99+' : '$unreadCount'),
              child: const Icon(Icons.notifications_outlined),
            ),
            onPressed: () {
              context.push(RouteNames.notificationsPath);
            },
          ),
                    IconButton(
            tooltip: l10n.equbTitle,
            icon: const Icon(Icons.savings_outlined),
            onPressed: () {
              context.push(RouteNames.equbPath);
            },
          ),
                    IconButton(
            tooltip: l10n.iddirTitle,
            icon: const Icon(Icons.volunteer_activism_outlined),
            onPressed: () {
              context.push(RouteNames.iddirPath);
            },
          ),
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

                  balanceAsync.when(
                    loading: () => const Card(
                      child: Padding(
                        padding: EdgeInsets.all(32),
                        child: Center(
                          child: CircularProgressIndicator(),
                        ),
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
                                  ref.invalidate(
                                    residentBalanceProvider,
                                  );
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

                        _TreasuryCard(
                          bankNameLabel: l10n.bankName,
                          accountNumberLabel: l10n.accountNumber,
                          accountNameLabel: l10n.accountName,
                          title: l10n.treasuryAccount,
                          bankName: balance.treasuryAccount.bankName,
                          accountNumber:
                              balance.treasuryAccount.accountNumber,
                          accountName: balance.treasuryAccount.accountName,
                        ),
                        const SizedBox(height: 16),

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

                  const SizedBox(height: 24),

                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.language,
                            style: textTheme.titleMedium,
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: AppLocaleConfig.supportedLocales
                                .map(
                                  (locale) => ChoiceChip(
                                    label: Text(
                                      AppLocaleConfig.displayNameFor(locale),
                                    ),
                                    selected:
                                        activeLocale.languageCode ==
                                            locale.languageCode,
                                    onSelected: (_) {
                                      ref
                                          .read(localeProvider.notifier)
                                          .setLocale(locale);
                                    },
                                  ),
                                )
                                .toList(),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            l10n.theme,
                            style: textTheme.titleMedium,
                          ),
                          const SizedBox(height: 12),
                          SegmentedButton<ThemeMode>(
                            segments: const [
                              ButtonSegment<ThemeMode>(
                                value: ThemeMode.system,
                                icon: Icon(Icons.brightness_auto_outlined),
                                label: Text('System'),
                              ),
                              ButtonSegment<ThemeMode>(
                                value: ThemeMode.light,
                                icon: Icon(Icons.light_mode_outlined),
                                label: Text('Light'),
                              ),
                              ButtonSegment<ThemeMode>(
                                value: ThemeMode.dark,
                                icon: Icon(Icons.dark_mode_outlined),
                                label: Text('Dark'),
                              ),
                            ],
                            selected: {activeThemeMode},
                            onSelectionChanged: (selection) {
                              ref
                                  .read(themeModeProvider.notifier)
                                  .setThemeMode(selection.first);
                            },
                          ),
                        ],
                      ),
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
                Expanded(
                  child: Text(title, style: textTheme.titleMedium),
                ),
              ],
            ),
            const Divider(height: 28),
            _DetailRow(label: bankNameLabel, value: bankName),
            _DetailRow(
              label: accountNumberLabel,
              value: accountNumber,
            ),
            _DetailRow(label: accountNameLabel, value: accountName),
          ],
        ),
      ),
    );
  }
}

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
                Expanded(
                  child: Text(title, style: textTheme.titleMedium),
                ),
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
                      _DetailRow(
                        label: periodLabel,
                        value: charge.period,
                      ),
                      _DetailRow(
                        label: amountLabel,
                        value: '$currency ${charge.amount}',
                      ),
                      _DetailRow(
                        label: paidAmountLabel,
                        value: '$currency ${charge.paidAmount}',
                      ),
                      _DetailRow(
                        label: statusLabel,
                        value: charge.status,
                      ),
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

class _DetailRow extends StatelessWidget {
  const _DetailRow({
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