import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/network/dio_client.dart';
import 'models/condo_unit.dart';

class RegistrationRepository {
  RegistrationRepository(this._dioClient);

  final DioClient _dioClient;

  /// `GET /public/condos/:code/units`
  Future<List<CondoBlockUnits>> getCondoUnits(String condoCode) async {
    final response = await _dioClient.get(
      'public/condos/$condoCode/units',
    );

    final data = response.data;
    final List<dynamic> blocks;
    if (data is List) {
      blocks = data;
    } else if (data is Map && data['blocks'] is List) {
      blocks = data['blocks'] as List<dynamic>;
    } else if (data is Map && data['data'] is List) {
      blocks = data['data'] as List<dynamic>;
    } else {
      blocks = [];
    }

    return blocks
        .whereType<Map>()
        .map(
          (b) => CondoBlockUnits.fromJson(
            Map<String, dynamic>.from(b),
          ),
        )
        .toList();
  }

  /// `POST /files/upload` (multipart, one image) → returns URL string.
  Future<String> uploadIdImage({
    required Uint8List bytes,
    required String filename,
  }) async {
    final lower = filename.toLowerCase();
    final isPng = lower.endsWith('.png');

    final formData = FormData.fromMap({
      'file': MultipartFile.fromBytes(
        bytes,
        filename: filename,
        contentType: isPng
            ? DioMediaType('image', 'png')
            : DioMediaType('image', 'jpeg'),
      ),
    });

    final response = await _dioClient.postMultipart(
      'files/upload',
      formData: formData,
    );

    final data = response.data;
    if (data is Map) {
      final inner = data['data'] is Map ? data['data'] as Map : data;
      final url = inner['url']?.toString() ??
          inner['fileUrl']?.toString() ??
          inner['path']?.toString();
      if (url != null && url.isNotEmpty) return url;
    }

    throw const UnknownAppException('Invalid file upload response.');
  }

  /// `POST /auth/register`
  Future<void> register({
    required String condoCode,
    required String fullName,
    required String phoneNumber,
    required String password,
    required String faydaId,
    required String unitId,
    required String frontIdUrl,
    required String backIdUrl,
    String? email,
  }) async {
    await _dioClient.post<dynamic>(
      'auth/register',
      data: {
        'condoCode': condoCode,
        'fullName': fullName,
        'phoneNumber': phoneNumber,
        'password': password,
        'faydaId': faydaId,
        'unitId': unitId,
        'frontIdUrl': frontIdUrl,
        'backIdUrl': backIdUrl,
        if (email != null && email.isNotEmpty) 'email': email,
      },
    );
  }
}

final registrationRepositoryProvider =
    Provider<RegistrationRepository>((ref) {
  return RegistrationRepository(ref.watch(dioClientProvider));
});