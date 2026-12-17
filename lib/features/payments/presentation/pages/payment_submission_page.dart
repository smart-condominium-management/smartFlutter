import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/error_localizer.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/payment_repository.dart';
import '../providers/payment_provider.dart';

class PaymentSubmissionPage extends ConsumerStatefulWidget {
  const PaymentSubmissionPage({super.key});

  @override
  ConsumerState<PaymentSubmissionPage> createState() =>
      _PaymentSubmissionPageState();
}

class _PaymentSubmissionPageState extends ConsumerState<PaymentSubmissionPage> {
  final _formKey = GlobalKey<FormState>();
  final _referenceController = TextEditingController();
  final _amountController = TextEditingController();

  String? _selectedMethod;
  bool _isSubmitting = false;

  // Per-field errors returned by the backend's VALIDATION_ERROR details.
  // Keys match the contract's request field names (referenceNumber, amount,
  // method) so backend `details[].field` maps directly.
  final Map<String, String> _serverFieldErrors = {};

  final List<String> _paymentMethods = [
    'CBE',
    'TELEBIRR',
    'CASH',
    'BANK_TRANSFER',
    'OTHER',
  ];

  @override
  void dispose() {
    _referenceController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _clearServerFieldError(String field) {
    if (_serverFieldErrors.remove(field) != null && mounted) {
      setState(() {});
    }
  }

  Future<void> _submitPayment() async {
    // Clear previous server-side errors before a new attempt.
    setState(() {
      _serverFieldErrors.clear();
    });

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      final payment = await ref
          .read(paymentRepositoryProvider)
          .submitPayment(
            referenceNumber: _referenceController.text.trim(),
            amount: _amountController.text.trim(),
            method: _selectedMethod!,
          );

      ref.invalidate(paymentHistoryProvider);
      ref.invalidate(filteredPaymentHistoryProvider);

      if (!mounted) return;

      setState(() {
        _referenceController.clear();
        _amountController.clear();
        _selectedMethod = null;
        _serverFieldErrors.clear();
      });

      final l10n = AppLocalizations.of(context);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${l10n.paymentSubmitted} (${payment.status})'),
          backgroundColor: Colors.green,
        ),
      );
    } on ValidationException catch (error) {
      if (!mounted) return;

      final l10n = AppLocalizations.of(context);

      // Map backend details to form fields (Contract §5.5: "Highlight fields
      // in error.details").
      setState(() {
        for (final detail in error.details) {
          _serverFieldErrors[detail.field] = detail.issue;
        }
      });

      final message = AppErrorLocalizer.messageForException(l10n, error);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    } on AppException catch (error) {
      if (!mounted) return;

      final l10n = AppLocalizations.of(context);
      final message = AppErrorLocalizer.messageForException(l10n, error);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    } catch (error, stackTrace) {
      debugPrint('UNEXPECTED PAYMENT ERROR: $error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).paymentSubmissionError),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.paymentSubmissionTitle)),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Icon(
                          Icons.payments_outlined,
                          size: 56,
                          color: colorScheme.primary,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          l10n.paymentSubmissionTitle,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 24),

                        TextFormField(
                          controller: _referenceController,
                          decoration: InputDecoration(
                            labelText: l10n.paymentReference,
                            hintText: l10n.paymentReferenceHint,
                            prefixIcon: const Icon(Icons.receipt_outlined),
                            border: const OutlineInputBorder(),
                            errorText: _serverFieldErrors['referenceNumber'],
                          ),
                          textCapitalization: TextCapitalization.characters,
                          onChanged: (_) =>
                              _clearServerFieldError('referenceNumber'),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return l10n.paymentReferenceHint;
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 18),

                        TextFormField(
                          controller: _amountController,
                          decoration: InputDecoration(
                            labelText: l10n.amount,
                            hintText: l10n.paymentAmountHint,
                            prefixText: 'ETB ',
                            prefixIcon: const Icon(Icons.attach_money),
                            border: const OutlineInputBorder(),
                            errorText: _serverFieldErrors['amount'],
                          ),
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'^\d*\.?\d{0,2}'),
                            ),
                          ],
                          onChanged: (_) => _clearServerFieldError('amount'),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return l10n.paymentAmountHint;
                            }

                            final amount = double.tryParse(value.trim());

                            if (amount == null || amount <= 0) {
                              return l10n.paymentAmountHint;
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 18),

                        DropdownButtonFormField<String>(
                          initialValue: _selectedMethod,
                          decoration: InputDecoration(
                            labelText: l10n.paymentMethod,
                            prefixIcon: const Icon(Icons.account_balance),
                            border: const OutlineInputBorder(),
                            errorText: _serverFieldErrors['method'],
                          ),
                          hint: Text(l10n.selectPaymentMethod),
                          items: _paymentMethods.map((method) {
                            return DropdownMenuItem<String>(
                              value: method,
                              child: Text(method.replaceAll('_', ' ')),
                            );
                          }).toList(),
                          onChanged: _isSubmitting
                              ? null
                              : (value) {
                                  _clearServerFieldError('method');
                                  setState(() {
                                    _selectedMethod = value;
                                  });
                                },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return l10n.selectPaymentMethod;
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 28),

                        FilledButton.icon(
                          onPressed: _isSubmitting ? null : _submitPayment,
                          icon: _isSubmitting
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.send),
                          label: Text(
                            _isSubmitting ? l10n.pending : l10n.submitPayment,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}