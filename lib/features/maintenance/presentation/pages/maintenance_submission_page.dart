import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/maintenance_repository.dart';
import '../../data/models/maintenance_report.dart';
import '../providers/maintenance_provider.dart';

class MaintenanceSubmissionPage extends ConsumerStatefulWidget {
  const MaintenanceSubmissionPage({super.key});

  @override
  ConsumerState<MaintenanceSubmissionPage> createState() =>
      _MaintenanceSubmissionPageState();
}

class _MaintenanceSubmissionPageState
    extends ConsumerState<MaintenanceSubmissionPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _imagePicker = ImagePicker();

  XFile? _selectedImage;
  Uint8List? _selectedImageBytes;
  String _selectedLanguage = 'am';
  bool _isSubmitting = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  // LOCALIZE MAINTENANCE STATUS
  String _localizedStatus(String value, AppLocalizations l10n) {
    switch (value.trim().toUpperCase()) {
      case 'REPORTED':
        return l10n.maintenanceStatusReported;
      default:
        return value;
    }
  }

  // LOCALIZE MAINTENANCE CATEGORY
  String _localizedCategory(String value, AppLocalizations l10n) {
    switch (value.trim().toUpperCase()) {
      case 'OTHER':
        return l10n.maintenanceCategoryOther;
      default:
        return value;
    }
  }

  // LOCALIZE MAINTENANCE PRIORITY
  String _localizedPriority(String value, AppLocalizations l10n) {
    switch (value.trim().toUpperCase()) {
      case 'MEDIUM':
        return l10n.maintenancePriorityMedium;
      default:
        return value;
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final l10n = AppLocalizations.of(context);

    try {
      final pickedFile = await _imagePicker.pickImage(
        source: source,
        imageQuality: 85,
      );

      if (pickedFile == null || !mounted) return;

      final bytes = await pickedFile.readAsBytes();

      final validationError = await _validateImage(
        pickedFile.name,
        bytes,
        l10n,
      );

      if (!mounted) return;

      if (validationError != null) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(validationError)));
        return;
      }

      setState(() {
        _selectedImage = pickedFile;
        _selectedImageBytes = bytes;
      });
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.maintenanceImageSelectError)));
    }
  }

  Future<String?> _validateImage(
    String filename,
    Uint8List bytes,
    AppLocalizations l10n,
  ) async {
    final path = filename.toLowerCase();

    final isJpeg = path.endsWith('.jpg') || path.endsWith('.jpeg');
    final isPng = path.endsWith('.png');

    if (!isJpeg && !isPng) {
      return l10n.maintenanceImageFormatError;
    }

    const maxSize = 5 * 1024 * 1024;

    if (bytes.length > maxSize) {
      return l10n.maintenanceImageSizeError;
    }

    final hasJpegSignature =
        bytes.length >= 3 &&
        bytes[0] == 0xFF &&
        bytes[1] == 0xD8 &&
        bytes[2] == 0xFF;

    final hasPngSignature =
        bytes.length >= 8 &&
        bytes[0] == 0x89 &&
        bytes[1] == 0x50 &&
        bytes[2] == 0x4E &&
        bytes[3] == 0x47 &&
        bytes[4] == 0x0D &&
        bytes[5] == 0x0A &&
        bytes[6] == 0x1A &&
        bytes[7] == 0x0A;

    if ((isJpeg && !hasJpegSignature) || (isPng && !hasPngSignature)) {
      return l10n.maintenanceImageInvalidError;
    }

    ui.Codec? codec;
    ui.Image? image;

    try {
      codec = await ui.instantiateImageCodec(bytes);
      final frame = await codec.getNextFrame();
      image = frame.image;

      final shortSide = image.width < image.height ? image.width : image.height;

      if (shortSide < 300) {
        return l10n.maintenanceImageDimensionsError;
      }
    } catch (_) {
      return l10n.maintenanceImageReadError;
    } finally {
      image?.dispose();
      codec?.dispose();
    }

    return null;
  }

  Future<void> _showImageSourceOptions() async {
    final l10n = AppLocalizations.of(context);

    await showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt_outlined),
                title: Text(l10n.maintenanceTakePhoto),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: Text(l10n.maintenanceChooseGallery),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _pickImage(ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  String _submissionErrorMessage(Object error, AppLocalizations l10n) {
    if (error is AppException) {
      switch (error.errorCode) {
        case 'VALIDATION_ERROR':
          final details = error.details
              .map((d) => '${d.field}: ${d.issue}')
              .join(', ');

          return details.isEmpty
              ? l10n.maintenanceCheckReportError
              : l10n.maintenanceCorrectFieldsError(details);

        case 'PAYLOAD_TOO_LARGE':
          return l10n.maintenancePhotoTooLargeError;

        case 'UNSUPPORTED_MEDIA_TYPE':
          return l10n.maintenancePhotoTypeError;

        case 'RATE_LIMITED':
          return l10n.maintenanceTooManyRequestsError;

        case 'INTERNAL_ERROR':
          return l10n.maintenanceServerError;

        default:
          return l10n.maintenanceSubmitError;
      }
    }

    if (error is TimeoutException) {
      return l10n.maintenanceRequestTimeoutError;
    }

    if (error is NetworkException) {
      return l10n.maintenanceNetworkError;
    }

    return l10n.maintenanceSubmitError;
  }

  Future<void> _submitReport() async {
    final l10n = AppLocalizations.of(context);

    if (!_formKey.currentState!.validate()) return;

    if (_selectedImage == null || _selectedImageBytes == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.maintenancePhotoRequired)));
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      final report = await ref
          .read(maintenanceRepositoryProvider)
          .submitReport(
            title: _titleController.text.trim(),
            description: _descriptionController.text.trim(),
            originalLang: _selectedLanguage,
            imageBytes: _selectedImageBytes!,
            imageFilename: _selectedImage!.name,
          );

      ref.invalidate(maintenanceHistoryProvider);

      if (!mounted) return;

      await _showSubmissionResult(report);
    } catch (error, stackTrace) {
      debugPrint('MAINTENANCE SUBMISSION ERROR: $error');
      debugPrint('MAINTENANCE SUBMISSION STACK: $stackTrace');

      if (!mounted) return;

      final message = _submissionErrorMessage(error, l10n);
      final code = error is AppException ? error.errorCode : null;

      await showDialog<void>(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            icon: Icon(
              Icons.error_outline,
              size: 44,
              color: Theme.of(dialogContext).colorScheme.error,
            ),
            title: Text(l10n.maintenanceCouldNotSubmit),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(message),
                if (code != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    '${l10n.maintenanceReference}: $code',
                    style: Theme.of(dialogContext).textTheme.bodySmall,
                  ),
                ],
              ],
            ),
            actions: [
              FilledButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(l10n.maintenanceOk),
              ),
            ],
          );
        },
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  Future<void> _showSubmissionResult(MaintenanceReport report) async {
    final l10n = AppLocalizations.of(context);

    final triageStatus = report.triageStatus?.toUpperCase();
    final needsReview = triageStatus == 'FALLBACK' || triageStatus == 'PENDING';

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          icon: Icon(
            needsReview ? Icons.info_outline : Icons.check_circle_outline,
            size: 48,
            color: needsReview ? Colors.orange : Colors.green,
          ),
          title: Text(l10n.maintenanceReportSubmitted),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.maintenanceReportSaved),
              const SizedBox(height: 16),
              _ResultRow(
                label: l10n.maintenanceStatus,
                value: _localizedStatus(report.status, l10n),
              ),
              _ResultRow(
                label: l10n.maintenanceCategory,
                value:
                    _localizedCategory(
                      report.category ?? report.aiCategory ?? '',
                      l10n,
                    ).isEmpty
                    ? l10n.maintenanceUnderReview
                    : _localizedCategory(
                        report.category ?? report.aiCategory ?? '',
                        l10n,
                      ),
              ),
              _ResultRow(
                label: l10n.maintenancePriority,
                value:
                    _localizedPriority(
                      report.priority ?? report.aiPriority ?? '',
                      l10n,
                    ).isEmpty
                    ? l10n.maintenanceUnderReview
                    : _localizedPriority(
                        report.priority ?? report.aiPriority ?? '',
                        l10n,
                      ),
              ),
              if (report.aiConfidence != null)
                _ResultRow(
                  label: l10n.maintenanceAiConfidence,
                  value: '${(report.aiConfidence! * 100).toStringAsFixed(0)}%',
                ),
              if (needsReview) ...[
                const SizedBox(height: 12),
                Text(
                  l10n.maintenanceReviewNotice,
                  style: const TextStyle(color: Colors.orange),
                ),
              ],
            ],
          ),
          actions: [
            FilledButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                context.pop();
              },
              child: Text(l10n.maintenanceDone),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.maintenanceTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text(
                    l10n.maintenanceDescribeProblem,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.maintenanceDescriptionHelp,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _titleController,
                    maxLength: 100,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      labelText: l10n.maintenanceReportTitleLabel,
                      hintText: l10n.maintenanceTitleHint,
                      border: const OutlineInputBorder(),
                      prefixIcon: const Icon(Icons.title),
                    ),
                    validator: (value) {
                      final title = value?.trim() ?? '';

                      if (title.length < 3) {
                        return l10n.maintenanceTitleMinError;
                      }

                      if (title.length > 100) {
                        return l10n.maintenanceTitleMaxError;
                      }

                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _descriptionController,
                    minLines: 4,
                    maxLines: 6,
                    maxLength: 1000,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      labelText: l10n.maintenanceDescriptionLabel,
                      hintText: l10n.maintenanceDescriptionHint,
                      alignLabelWithHint: true,
                      border: const OutlineInputBorder(),
                    ),
                    validator: (value) {
                      final description = value?.trim() ?? '';

                      if (description.length < 5) {
                        return l10n.maintenanceDescriptionMinError;
                      }

                      if (description.length > 1000) {
                        return l10n.maintenanceDescriptionMaxError;
                      }

                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedLanguage,
                    decoration: InputDecoration(
                      labelText: l10n.maintenanceOriginalLanguage,
                      border: const OutlineInputBorder(),
                      prefixIcon: const Icon(Icons.language),
                    ),
                    items: [
                      DropdownMenuItem(
                        value: 'am',
                        child: Text(l10n.maintenanceAmharic),
                      ),
                      DropdownMenuItem(
                        value: 'om',
                        child: Text(l10n.maintenanceOromo),
                      ),
                      DropdownMenuItem(
                        value: 'en',
                        child: Text(l10n.maintenanceEnglish),
                      ),
                    ],
                    onChanged: _isSubmitting
                        ? null
                        : (value) {
                            if (value != null) {
                              setState(() {
                                _selectedLanguage = value;
                              });
                            }
                          },
                  ),
                  const SizedBox(height: 24),
                  Text(
                    l10n.maintenanceProblemPhoto,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.maintenancePhotoHelp,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (_selectedImage != null) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.memory(
                        _selectedImageBytes!,
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: _isSubmitting
                            ? null
                            : () {
                                setState(() {
                                  _selectedImage = null;
                                  _selectedImageBytes = null;
                                });
                              },
                        icon: const Icon(Icons.delete_outline),
                        label: Text(l10n.maintenanceRemovePhoto),
                      ),
                    ),
                  ] else
                    OutlinedButton.icon(
                      onPressed: _isSubmitting ? null : _showImageSourceOptions,
                      icon: const Icon(Icons.add_a_photo_outlined),
                      label: Text(l10n.maintenanceSelectPhoto),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 110),
                      ),
                    ),
                  const SizedBox(height: 28),
                  FilledButton.icon(
                    onPressed: _isSubmitting ? null : _submitReport,
                    icon: _isSubmitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.send_outlined),
                    label: Text(
                      _isSubmitting
                          ? l10n.maintenanceSubmitting
                          : l10n.maintenanceSubmitReport,
                    ),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(double.infinity, 52),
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

class _ResultRow extends StatelessWidget {
  const _ResultRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
