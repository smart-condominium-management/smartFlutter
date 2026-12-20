import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/error_localizer.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/lost_found_repository.dart';
import '../providers/lost_found_provider.dart';

class LostFoundCreatePage extends ConsumerStatefulWidget {
  const LostFoundCreatePage({super.key});

  @override
  ConsumerState<LostFoundCreatePage> createState() =>
      _LostFoundCreatePageState();
}

class _LostFoundCreatePageState
    extends ConsumerState<LostFoundCreatePage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();

  String _type = 'LOST';
  String _category = 'OTHER';
  String _lang = 'EN';
  DateTime _dateLostFound = DateTime.now();
  bool _submitting = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dateLostFound,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 1)),
    );
    if (picked != null) {
      setState(() => _dateLostFound = picked);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _submitting = true);

    try {
      await ref.read(lostFoundRepositoryProvider).createItem(
            type: _type,
            category: _category,
            title: _titleController.text.trim(),
            description: _descriptionController.text.trim(),
            location: _locationController.text.trim(),
            originalLang: _lang,
            dateLostFound: _dateLostFound,
          );

      ref.invalidate(lostFoundListProvider);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).lostFoundCreated),
          backgroundColor: Colors.green,
        ),
      );

      context.pop();
    } catch (error) {
      if (!mounted) return;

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
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.lostFoundNew)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(value: 'LOST', label: Text('LOST')),
                      ButtonSegment(value: 'FOUND', label: Text('FOUND')),
                    ],
                    selected: {_type},
                    onSelectionChanged: (s) =>
                        setState(() => _type = s.first),
                  ),
                  const SizedBox(height: 16),

                  DropdownButtonFormField<String>(
                    initialValue: _category,
                    decoration: const InputDecoration(
                      labelText: 'Category',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                          value: 'ELECTRONICS',
                          child: Text('Electronics')),
                      DropdownMenuItem(
                          value: 'DOCUMENTS',
                          child: Text('Documents')),
                      DropdownMenuItem(
                          value: 'KEYS', child: Text('Keys')),
                      DropdownMenuItem(
                          value: 'CLOTHING',
                          child: Text('Clothing')),
                      DropdownMenuItem(
                          value: 'JEWELRY',
                          child: Text('Jewelry')),
                      DropdownMenuItem(
                          value: 'OTHER', child: Text('Other')),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _category = v);
                    },
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: 'Title',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    controller: _descriptionController,
                    minLines: 3,
                    maxLines: 6,
                    decoration: const InputDecoration(
                      labelText: 'Description',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 16),

                  TextFormField(
                    controller: _locationController,
                    decoration: const InputDecoration(
                      labelText: 'Location',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 16),

                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.calendar_today_outlined),
                    title: const Text('Date lost/found'),
                    subtitle: Text(
                      '${_dateLostFound.year}-'
                      '${_dateLostFound.month.toString().padLeft(2, '0')}-'
                      '${_dateLostFound.day.toString().padLeft(2, '0')}',
                    ),
                    trailing: const Icon(Icons.edit_outlined),
                    onTap: _pickDate,
                  ),
                  const SizedBox(height: 16),

                  DropdownButtonFormField<String>(
                    initialValue: _lang,
                    decoration: const InputDecoration(
                      labelText: 'Language',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                          value: 'EN', child: Text('English')),
                      DropdownMenuItem(
                          value: 'AM', child: Text('Amharic')),
                      DropdownMenuItem(
                          value: 'OM', child: Text('Afaan Oromo')),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _lang = v);
                    },
                  ),
                  const SizedBox(height: 24),

                  FilledButton.icon(
                    onPressed: _submitting ? null : _submit,
                    icon: _submitting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          )
                        : const Icon(Icons.send),
                    label: Text(
                      _submitting ? l10n.pending : l10n.save,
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