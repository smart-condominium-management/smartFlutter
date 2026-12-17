import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/errors/app_exception.dart';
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
  String _selectedLanguage = 'en';
  bool _isSubmitting = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final pickedFile = await _imagePicker.pickImage(
        source: source,
        imageQuality: 85,
      );

      if (pickedFile == null || !mounted) return;

      final bytes = await pickedFile.readAsBytes();

      final validationError = await _validateImage(pickedFile.name, bytes);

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

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Unable to select or process the image. Please try again.',
          ),
        ),
      );
    }
  }

  Future<String?> _validateImage(String filename, Uint8List bytes) async {
    final path = filename.toLowerCase();

    final isJpeg = path.endsWith('.jpg') || path.endsWith('.jpeg');
    final isPng = path.endsWith('.png');

    if (!isJpeg && !isPng) {
      return 'Only JPEG and PNG images are supported.';
    }

    const maxSize = 5 * 1024 * 1024;

    if (bytes.length > maxSize) {
      return 'Image size must not exceed 5 MB.';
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
      return 'The selected file is not a valid JPEG or PNG image.';
    }

    ui.Codec? codec;
    ui.Image? image;

    try {
      codec = await ui.instantiateImageCodec(bytes);
      final frame = await codec.getNextFrame();
      image = frame.image;

      final shortSide = image.width < image.height ? image.width : image.height;

      if (shortSide < 300) {
        return 'Image dimensions must be at least 300 pixels on the short side.';
      }
    } catch (_) {
      return 'Unable to read the image. Please select another photo.';
    } finally {
      image?.dispose();
      codec?.dispose();
    }

    return null;
  }

  Future<void> _showImageSourceOptions() async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt_outlined),
                title: const Text('Take a photo'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: const Text('Choose from gallery'),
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

  /// Maps the documented backend `error.code` values for `POST /reports`
  /// to resident-facing text (Contract Sections 5.5 & 20). Never displays
  /// `error.message`.
  String _submissionErrorMessage(Object error) {
    if (error is AppException) {
      switch (error.errorCode) {
        case 'VALIDATION_ERROR':
          final details = error.details
              .map((d) => '${d.field}: ${d.issue}')
              .join(', ');
          return details.isEmpty
              ? 'Please check the report details and try again.'
              : 'Please correct the following: $details';
        case 'PAYLOAD_TOO_LARGE':
          return 'The photo is too large. Please choose a photo under 5 MB.';
        case 'UNSUPPORTED_MEDIA_TYPE':
          return 'The photo must be a JPEG or PNG image.';
        case 'RATE_LIMITED':
          return 'Too many requests. Please wait a moment and try again.';
        case 'INTERNAL_ERROR':
          return 'The server could not process the report. Please try again.';
        default:
          return 'The report could not be submitted. Please try again.';
      }
    }

    if (error is TimeoutException) {
      return 'The request timed out. Check your connection and try again.';
    }
    if (error is NetworkException) {
      return 'Network unavailable. Check your connection and try again.';
    }

    return 'The report could not be submitted. Please try again.';
  }

  Future<void> _submitReport() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedImage == null || _selectedImageBytes == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a photo of the problem.')),
      );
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

      final message = _submissionErrorMessage(error);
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
            title: const Text('Could not submit report'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(message),
                if (code != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    'Reference: $code',
                    style: Theme.of(dialogContext).textTheme.bodySmall,
                  ),
                ],
              ],
            ),
            actions: [
              FilledButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('OK'),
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
          title: const Text('Report submitted'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Your maintenance report has been saved successfully.',
              ),
              const SizedBox(height: 16),
              _ResultRow(label: 'Status', value: report.status),
              _ResultRow(
                label: 'Category',
                value: report.category ?? report.aiCategory ?? 'Under review',
              ),
              _ResultRow(
                label: 'Priority',
                value: report.priority ?? report.aiPriority ?? 'Under review',
              ),
              if (report.aiConfidence != null)
                _ResultRow(
                  label: 'AI confidence',
                  value: '${(report.aiConfidence! * 100).toStringAsFixed(0)}%',
                ),
              if (needsReview) ...[
                const SizedBox(height: 12),
                const Text(
                  'Your report is saved and its AI assessment is under review.',
                  style: TextStyle(color: Colors.orange),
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
              child: const Text('Done'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Report a Maintenance Problem')),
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
                    'Describe the problem',
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Provide details and a photo so the maintenance team can assess the issue.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 24),

                  TextFormField(
                    controller: _titleController,
                    maxLength: 100,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Report title',
                      hintText: 'Example: Leaking pipe',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.title),
                    ),
                    validator: (value) {
                      final title = value?.trim() ?? '';

                      if (title.length < 3) {
                        return 'Title must contain at least 3 characters.';
                      }

                      if (title.length > 100) {
                        return 'Title cannot exceed 100 characters.';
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
                    decoration: const InputDecoration(
                      labelText: 'Description',
                      hintText: 'Explain what happened and where...',
                      alignLabelWithHint: true,
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      final description = value?.trim() ?? '';

                      if (description.length < 5) {
                        return 'Description must contain at least 5 characters.';
                      }

                      if (description.length > 1000) {
                        return 'Description cannot exceed 1000 characters.';
                      }

                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  DropdownButtonFormField<String>(
                    initialValue: _selectedLanguage,
                    decoration: const InputDecoration(
                      labelText: 'Original language',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.language),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'am', child: Text('Amharic')),
                      DropdownMenuItem(value: 'om', child: Text('Afaan Oromo')),
                      DropdownMenuItem(value: 'en', child: Text('English')),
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
                    'Problem photo',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'A clear JPEG or PNG photo is required. Maximum size: 5 MB.',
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
                        label: const Text('Remove photo'),
                      ),
                    ),
                  ] else
                    OutlinedButton.icon(
                      onPressed: _isSubmitting ? null : _showImageSourceOptions,
                      icon: const Icon(Icons.add_a_photo_outlined),
                      label: const Text('Select a photo'),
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
                      _isSubmitting ? 'Submitting...' : 'Submit report',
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