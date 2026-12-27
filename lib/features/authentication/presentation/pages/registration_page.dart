import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/error_localizer.dart';
import '../../../../core/router/route_names.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/condo_unit.dart';
import '../../data/registration_repository.dart';

class RegistrationPage extends ConsumerStatefulWidget {
  const RegistrationPage({super.key});

  @override
  ConsumerState<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends ConsumerState<RegistrationPage> {
  final _formKey = GlobalKey<FormState>();
  final _condoCodeController = TextEditingController();
  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _faydaController = TextEditingController();
  final _emailController = TextEditingController();
  final _imagePicker = ImagePicker();

  List<CondoBlockUnits> _blocks = const [];
  CondoUnit? _selectedUnit;

  XFile? _frontFile;
  Uint8List? _frontBytes;
  XFile? _backFile;
  Uint8List? _backBytes;

  bool _isLoading = false;
  bool _isLoadingUnits = false;

  @override
  void dispose() {
    _condoCodeController.dispose();
    _fullNameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _faydaController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _loadUnits() async {
    final code = _condoCodeController.text.trim();
    if (code.isEmpty) return;

    setState(() {
      _isLoadingUnits = true;
      _blocks = const [];
      _selectedUnit = null;
    });

    try {
      final blocks = await ref
          .read(registrationRepositoryProvider)
          .getCondoUnits(code);

      if (!mounted) return;
      setState(() => _blocks = blocks);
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
      if (mounted) setState(() => _isLoadingUnits = false);
    }
  }

  Future<void> _pickImage({required bool isFront}) async {
    final picked = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (picked == null) return;

    final bytes = await picked.readAsBytes();
    if (!mounted) return;

    setState(() {
      if (isFront) {
        _frontFile = picked;
        _frontBytes = bytes;
      } else {
        _backFile = picked;
        _backBytes = bytes;
      }
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedUnit == null) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.regSelectUnitError)),
      );
      return;
    }
    if (_frontBytes == null || _backBytes == null) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.regUploadIdError)),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final repo = ref.read(registrationRepositoryProvider);

      final frontUrl = await repo.uploadIdImage(
        bytes: _frontBytes!,
        filename: _frontFile!.name,
      );
      final backUrl = await repo.uploadIdImage(
        bytes: _backBytes!,
        filename: _backFile!.name,
      );

      await repo.register(
        condoCode: _condoCodeController.text.trim(),
        fullName: _fullNameController.text.trim(),
        phoneNumber: _phoneController.text.trim(),
        password: _passwordController.text,
        faydaId: _faydaController.text.trim(),
        unitId: _selectedUnit!.id,
        frontIdUrl: frontUrl,
        backIdUrl: backUrl,
        email: _emailController.text.trim(),
      );

      if (!mounted) return;

      final l10n = AppLocalizations.of(context);
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          icon: const Icon(Icons.check_circle_outline, size: 44),
          title: Text(l10n.regSuccessTitle),
          content: Text(l10n.regSuccessBody),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l10n.maintenanceDone),
            ),
          ],
        ),
      );

      if (!mounted) return;
      context.go(RouteNames.loginPath);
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
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.register)),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: _condoCodeController,
                      textCapitalization: TextCapitalization.characters,
                      decoration: InputDecoration(
                        labelText: l10n.regCondoCode,
                        hintText: 'CND-AYT-4821',
                        border: const OutlineInputBorder(),
                        suffixIcon: IconButton(
                          icon: _isLoadingUnits
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.search),
                          onPressed: _isLoadingUnits ? null : _loadUnits,
                        ),
                      ),
                      validator: (v) =>
                          (v == null || v.trim().isEmpty)
                              ? l10n.regCondoCodeRequired
                              : null,
                    ),
                    const SizedBox(height: 16),

                    if (_blocks.isNotEmpty) ...[
                      DropdownButtonFormField<String>(
                        initialValue: _selectedUnit?.id,
                        decoration: InputDecoration(
                          labelText: l10n.regUnit,
                          border: const OutlineInputBorder(),
                        ),
                        items: _blocks
                            .expand(
                              (block) => block.units.map(
                                (unit) => DropdownMenuItem<String>(
                                  value: unit.id,
                                  child: Text(
                                    '${block.blockName} - ${unit.label}',
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (id) {
                          if (id == null) return;
                          final allUnits = _blocks
                              .expand((b) => b.units)
                              .toList();
                          setState(() {
                            _selectedUnit = allUnits.firstWhere(
                              (u) => u.id == id,
                            );
                          });
                        },
                        validator: (v) => (v == null || v.isEmpty)
                            ? l10n.regSelectUnitError
                            : null,
                      ),
                      const SizedBox(height: 16),
                    ],

                    TextFormField(
                      controller: _fullNameController,
                      textCapitalization: TextCapitalization.words,
                      decoration: InputDecoration(
                        labelText: l10n.regFullName,
                        border: const OutlineInputBorder(),
                      ),
                      validator: (v) =>
                          (v == null || v.trim().length < 3)
                              ? l10n.regFullNameRequired
                              : null,
                    ),
                    const SizedBox(height: 16),

                    TextFormField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        labelText: l10n.phoneNumber,
                        hintText: l10n.phoneHint,
                        border: const OutlineInputBorder(),
                      ),
                      validator: (value) {
                        final phone = value?.trim() ?? '';
                        if (phone.isEmpty) return l10n.phoneRequiredError;
                        final pattern =
                            RegExp(r'^(?:\+251[79]\d{8}|0[79]\d{8})$');
                        if (!pattern.hasMatch(phone)) {
                          return l10n.phoneFormatError;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    TextFormField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: l10n.password,
                        border: const OutlineInputBorder(),
                      ),
                      validator: (v) => (v == null || v.length < 8)
                          ? l10n.regPasswordTooShort
                          : null,
                    ),
                    const SizedBox(height: 16),

                    TextFormField(
                      controller: _faydaController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: l10n.regFaydaId,
                        border: const OutlineInputBorder(),
                      ),
                      validator: (v) =>
                          (v == null || v.trim().length < 12)
                              ? l10n.regFaydaRequired
                              : null,
                    ),
                    const SizedBox(height: 16),

                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: l10n.regEmailOptional,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 24),

                    Text(
                      l10n.regIdUploadTitle,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 10),

                    _IdUploadBox(
                      label: l10n.regFrontId,
                      bytes: _frontBytes,
                      onPick: () => _pickImage(isFront: true),
                    ),
                    const SizedBox(height: 12),
                    _IdUploadBox(
                      label: l10n.regBackId,
                      bytes: _backBytes,
                      onPick: () => _pickImage(isFront: false),
                    ),

                    const SizedBox(height: 24),

                    SizedBox(
                      height: 52,
                      child: FilledButton(
                        onPressed: _isLoading ? null : _submit,
                        child: _isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(l10n.register),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _IdUploadBox extends StatelessWidget {
  const _IdUploadBox({
    required this.label,
    required this.bytes,
    required this.onPick,
  });

  final String label;
  final Uint8List? bytes;
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPick,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.all(12),
        minimumSize: const Size(double.infinity, 96),
      ),
      child: bytes == null
          ? Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.add_a_photo_outlined),
                const SizedBox(width: 8),
                Text(label),
              ],
            )
          : Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.memory(
                    bytes!,
                    height: 90,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 6),
                Text(label),
              ],
            ),
    );
  }
}