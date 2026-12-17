import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/network/dio_client.dart';
import 'models/equb.dart';

class EqubRepository {
  EqubRepository(this._dioClient);

  final DioClient _dioClient;

  Future<List<Equb>> getEqubs({String? status}) async {
    final response = await _dioClient.get(
      'equbs',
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
        .map((e) => Equb.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<Equb> getEqub(String id) async {
    final response = await _dioClient.get('equbs/$id');
    final data = response.data;

    if (data is Map<String, dynamic>) {
      return Equb.fromJson(_unwrap(data));
    }
    if (data is Map) {
      return Equb.fromJson(_unwrap(Map<String, dynamic>.from(data)));
    }
    throw const UnknownAppException('Invalid Equb response.');
  }

  Future<Equb> createEqub({
    required String name,
    required int cycleDays,
    required String amount,
    required int maxMembers,
    int minMembers = 2,
    String originalLang = 'en',
  }) async {
    final response = await _dioClient.post(
      'equbs',
      data: {
        'name': name,
        'originalLang': originalLang,
        'cycleDays': cycleDays,
        'amount': amount,
        'maxMembers': maxMembers,
        'minMembers': minMembers,
      },
    );

    final data = response.data;
    if (data is Map<String, dynamic>) {
      return Equb.fromJson(_unwrap(data));
    }
    if (data is Map) {
      return Equb.fromJson(_unwrap(Map<String, dynamic>.from(data)));
    }
    throw const UnknownAppException('Invalid Equb response.');
  }

  Future<void> requestToJoin(String equbId) async {
    await _dioClient.post('equbs/$equbId/join-requests');
  }

  Future<void> cancelEqub(String equbId) async {
    await _dioClient.post('equbs/$equbId/cancel');
  }

  Future<void> startEqub(String equbId) async {
    await _dioClient.post('equbs/$equbId/start');
  }

  Future<List<EqubRound>> getRounds(String equbId) async {
    final response = await _dioClient.get('equbs/$equbId/rounds');
    final data = response.data;
    final List<dynamic> items;
    if (data is List) {
      items = data;
    } else if (data is Map && data['data'] is List) {
      items = data['data'] as List<dynamic>;
    } else if (data is Map && data['rounds'] is List) {
      items = data['rounds'] as List<dynamic>;
    } else {
      items = [];
    }

    return items
        .whereType<Map>()
        .map((r) => EqubRound.fromJson(Map<String, dynamic>.from(r)))
        .toList();
  }

  Future<void> drawRound(String equbId, int roundNo) async {
    await _dioClient.post('equbs/$equbId/rounds/$roundNo/draw');
  }

  static Map<String, dynamic> _unwrap(Map<String, dynamic> json) {
    final inner = json['data'];
    if (inner is Map) {
      return Map<String, dynamic>.from(inner);
    }
    return json;
  }
}

final equbRepositoryProvider = Provider<EqubRepository>((ref) {
  return EqubRepository(ref.watch(dioClientProvider));
});