import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/network/dio_client.dart';
import 'models/maintenance_report.dart';

class MaintenanceRepository {
  MaintenanceRepository(this._dioClient);

  final DioClient _dioClient;

  /// Fetch maintenance reports submitted by the current resident.
  Future<List<MaintenanceReport>> getMyReports() async {
    final response = await _dioClient.get('reports/me');
    final data = response.data;

    final List<dynamic> reports;

    if (data is List) {
      reports = data;
    } else if (data is Map && data['data'] is List) {
      reports = data['data'] as List<dynamic>;
    } else if (data is Map && data['reports'] is List) {
      reports = data['reports'] as List<dynamic>;
    } else {
      reports = [];
    }

    return reports
        .whereType<Map>()
        .map(
          (report) =>
              MaintenanceReport.fromJson(Map<String, dynamic>.from(report)),
        )
        .toList();
  }

  /// Submit a maintenance report with its required photo.
  Future<MaintenanceReport> submitReport({
    required String title,
    required String description,
    required String originalLang,
    required Uint8List imageBytes,
    required String imageFilename,
    String? unitId,
  }) async {
    final filename = imageFilename.toLowerCase();
    final isPng = filename.endsWith('.png');

    // Backend expects UPPERCASE enum: EN, AM, OM.
    // Accept whatever the caller passes and normalize here.
    final normalizedLang = originalLang.trim().toUpperCase();

    // IMPORTANT: The backend field name is file, NOT image.
    // Multer on the server is configured with .single("file").
    final formData = FormData.fromMap({
      'title': title,
      'description': description,
      'originalLang': normalizedLang,
      if (unitId != null && unitId.isNotEmpty) 'unitId': unitId,
      'file': MultipartFile.fromBytes(
        imageBytes,
        filename: imageFilename,
        contentType: isPng
            ? DioMediaType('image', 'png')
            : DioMediaType('image', 'jpeg'),
      ),
    });

    final response = await _dioClient.postMultipart(
      'reports',
      formData: formData,
    );

    final data = response.data;

    if (data is! Map) {
      throw const UnknownAppException(
        'Maintenance report response was not a JSON object.',
      );
    }

    // Backend returns the report object directly (not wrapped in { data }).
    final reportData = data['data'] is Map ? data['data'] as Map : data;

    return MaintenanceReport.fromJson(Map<String, dynamic>.from(reportData));
  }
}

final maintenanceRepositoryProvider = Provider<MaintenanceRepository>((ref) {
  return MaintenanceRepository(ref.watch(dioClientProvider));
});