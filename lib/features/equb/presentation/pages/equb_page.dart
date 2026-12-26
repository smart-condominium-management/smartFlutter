import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/error_localizer.dart';
import '../../../../core/router/route_names.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/equb_repository.dart';
import '../../data/models/equb.dart';
import '../providers/equb_provider.dart';

class EqubPage extends ConsumerWidget {
  const EqubPage({super.key});

  Future<void> _createEqub(BuildContext context, WidgetRef ref) async {
    final created = await showDialog<bool>(
      context: context,
      builder: (_) => const _CreateEqubDialog(),
    );

    if (created != true || !context.mounted) return;

    ref.invalidate(equbListProvider);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Equb created successfully!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final equbsAsync = ref.watch(equbListProvider);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.equbTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _createEqub(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Create Equb'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: equbsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) {
                final msg = error is AppException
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
                        Text(l10n.equbLoadError, style: textTheme.titleMedium),
                        const SizedBox(height: 8),
                        Text(msg, style: textTheme.bodySmall),
                        const SizedBox(height: 16),
                        FilledButton.icon(
                          onPressed: () => ref.invalidate(equbListProvider),
                          icon: const Icon(Icons.refresh),
                          label: Text(l10n.retry),
                        ),
                      ],
                    ),
                  ),
                );
              },
              data: (equbs) {
                if (equbs.isEmpty) {
                  return RefreshIndicator(
                    onRefresh: () async {
                      ref.invalidate(equbListProvider);
                      await ref.read(equbListProvider.future);
                    },
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(24),
                      children: [
                        const SizedBox(height: 100),
                        Icon(
                          Icons.savings_outlined,
                          size: 64,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 16),
                        Center(
                          child: Text(
                            l10n.noEqubs,
                            style: textTheme.titleMedium,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Center(
                          child: Text(
                            'Create an Equb group or check again later.',
                            textAlign: TextAlign.center,
                            style: textTheme.bodyMedium,
                          ),
                        ),
                        const SizedBox(height: 100),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(equbListProvider);
                    await ref.read(equbListProvider.future);
                  },
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(16),
                    itemCount: equbs.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final equb = equbs[index];

                      return _EqubCard(
                        equb: equb,
                        onTap: () {
                          context.pushNamed(
                            RouteNames.equbDetail,
                            pathParameters: {'id': equb.id},
                            extra: equb,
                          );
                        },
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

class _CreateEqubDialog extends ConsumerStatefulWidget {
  const _CreateEqubDialog();

  @override
  ConsumerState<_CreateEqubDialog> createState() => _CreateEqubDialogState();
}

class _CreateEqubDialogState extends ConsumerState<_CreateEqubDialog> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _amountController = TextEditingController();
  final _cycleController = TextEditingController(text: '30');
  final _maxMembersController = TextEditingController(text: '10');
  final _minMembersController = TextEditingController(text: '2');

  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    _cycleController.dispose();
    _maxMembersController.dispose();
    _minMembersController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final amount = double.parse(_amountController.text.trim());
    final cycleDays = int.parse(_cycleController.text.trim());
    final maxMembers = int.parse(_maxMembersController.text.trim());
    final minMembers = int.parse(_minMembersController.text.trim());

    setState(() => _isSubmitting = true);

    try {
      await ref
          .read(equbRepositoryProvider)
          .createEqub(
            name: _nameController.text.trim(),
            cycleDays: cycleDays,
            amount: amount.toStringAsFixed(2),
            maxMembers: maxMembers,
            minMembers: minMembers,
            originalLang: 'en',
          );

      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;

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

      setState(() => _isSubmitting = false);
    }
  }

  String? _positiveNumber(String? value, String label) {
    final number = double.tryParse(value?.trim() ?? '');

    if (number == null || number <= 0) {
      return 'Enter a valid $label greater than zero.';
    }

    return null;
  }

  String? _positiveInteger(String? value, String label) {
    final number = int.tryParse(value?.trim() ?? '');

    if (number == null || number <= 0) {
      return 'Enter a valid $label greater than zero.';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create an Equb'),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Equb name',
                    hintText: 'Example: Monthly Family Equb',
                    prefixIcon: Icon(Icons.groups_outlined),
                  ),
                  textCapitalization: TextCapitalization.words,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Enter an Equb name.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _amountController,
                  decoration: const InputDecoration(
                    labelText: 'Contribution amount (ETB)',
                    prefixIcon: Icon(Icons.payments_outlined),
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  validator: (value) => _positiveNumber(value, 'amount'),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _cycleController,
                  decoration: const InputDecoration(
                    labelText: 'Contribution cycle (days)',
                    prefixIcon: Icon(Icons.calendar_today_outlined),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) => _positiveInteger(value, 'cycle'),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _minMembersController,
                  decoration: const InputDecoration(
                    labelText: 'Minimum members',
                    prefixIcon: Icon(Icons.group_outlined),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) =>
                      _positiveInteger(value, 'minimum members'),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _maxMembersController,
                  decoration: const InputDecoration(
                    labelText: 'Maximum members',
                    prefixIcon: Icon(Icons.groups_outlined),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    final error = _positiveInteger(value, 'maximum members');
                    if (error != null) return error;

                    final min = int.tryParse(_minMembersController.text.trim());
                    final max = int.tryParse(value!.trim());

                    if (min != null && max != null && max < min) {
                      return 'Maximum must be at least the minimum.';
                    }

                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSubmitting
              ? null
              : () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _isSubmitting ? null : _submit,
          child: _isSubmitting
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Create'),
        ),
      ],
    );
  }
}

class _EqubCard extends StatelessWidget {
  const _EqubCard({required this.equb, required this.onTap});

  final Equb equb;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.savings_outlined),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      equb.name,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  _StatusChip(status: equb.status),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _Info(
                      label: 'Amount',
                      value: '${equb.currency} ${equb.amount}',
                    ),
                  ),
                  Expanded(
                    child: _Info(
                      label: 'Members',
                      value: '${equb.membersCount}/${equb.maxMembers}',
                    ),
                  ),
                  Expanded(
                    child: _Info(
                      label: 'Cycle',
                      value: '${equb.cycleDays} days',
                    ),
                  ),
                ],
              ),
              if (equb.myStatus != null) ...[
                const SizedBox(height: 10),
                Text(
                  'My status: ${equb.myStatus}',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status.toUpperCase()) {
      'OPEN' => Colors.blue,
      'ACTIVE' => Colors.green,
      'COMPLETED' => Colors.grey,
      'CANCELLED' => Colors.red,
      _ => Theme.of(context).colorScheme.outline,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.replaceAll('_', ' '),
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}
