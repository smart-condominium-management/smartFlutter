import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/network/dio_client.dart';
import 'models/iddir.dart';

class IddirRepository {
  IddirRepository(this._dioClient);

  final DioClient _dioClient;

  Future<List<Iddir>> getIddirs() async {
    final response = await _dioClient.get('iddirs');
    final data = response.data;

    final List<dynamic> items;
    if (data is List) {
      items = data;
    } else if (data is Map && data['data'] is List) {
      items = data['data'] as List<dynamic>;
    } else {
      items = [];
    }

    return items
        .whereType<Map>()
        .map((e) => Iddir.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<Iddir> getIddir(String id) async {
    final response = await _dioClient.get('iddirs/$id');
    final data = response.data;

    if (data is Map<String, dynamic>) {
      return Iddir.fromJson(_unwrap(data));
    }
    if (data is Map) {
      return Iddir.fromJson(_unwrap(Map<String, dynamic>.from(data)));
    }
    throw const UnknownAppException('Invalid Iddir response.');
  }

  Future<void> requestToJoin(String iddirId) async {
    await _dioClient.post('iddirs/$iddirId/join-requests');
  }

  Future<List<IddirClaim>> getClaims(String iddirId, {String? status}) async {
    final response = await _dioClient.get(
      'iddirs/$iddirId/claims',
      queryParameters: {
        'status': ?status,
      },
    );

    final data = response.data;
    final List<dynamic> items;
    if (data is List) {
      items = data;
    } else if (data is Map && data['data'] is List) {
      items = data['data'] as List<dynamic>;
    } else {
      items = [];
    }

    return items
        .whereType<Map>()
        .map((c) => IddirClaim.fromJson(Map<String, dynamic>.from(c)))
        .toList();
  }

  Future<IddirClaim> submitClaim({
    required String iddirId,
    required String type,
    required String amountRequested,
    required String reason,
  }) async {
    final response = await _dioClient.post(
      'iddirs/$iddirId/claims',
      data: {
        'type': type,
        'amountRequested': amountRequested,
        'reason': reason,
      },
    );

    final data = response.data;
    if (data is Map<String, dynamic>) {
      return IddirClaim.fromJson(_unwrap(data));
    }
    if (data is Map) {
      return IddirClaim.fromJson(_unwrap(Map<String, dynamic>.from(data)));
    }
    throw const UnknownAppException('Invalid Iddir claim response.');
  }

  static Map<String, dynamic> _unwrap(Map<String, dynamic> json) {
    final inner = json['data'];
    if (inner is Map) {
      return Map<String, dynamic>.from(inner);
    }
    return json;
  }
}

final iddirRepositoryProvider = Provider<IddirRepository>((ref) {
  return IddirRepository(ref.watch(dioClientProvider));
});