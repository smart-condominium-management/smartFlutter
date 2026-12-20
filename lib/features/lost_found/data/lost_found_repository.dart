import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/network/dio_client.dart';
import 'models/lost_found_item.dart';

class LostFoundRepository {
  LostFoundRepository(this._dioClient);

  final DioClient _dioClient;

  Future<List<LostFoundItem>> getItems({
    String? type,
    String? status,
  }) async {
    final response = await _dioClient.get(
      'lost-found',
      queryParameters: {
        'type': ?type,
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
        .map((e) => LostFoundItem.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<LostFoundItem> getItem(String id) async {
    final response = await _dioClient.get('lost-found/$id');
    final data = response.data;
    if (data is Map<String, dynamic>) {
      return LostFoundItem.fromJson(_unwrap(data));
    }
    if (data is Map) {
      return LostFoundItem.fromJson(_unwrap(Map<String, dynamic>.from(data)));
    }
    throw const UnknownAppException('Invalid Lost & Found response.');
  }

  Future<LostFoundItem> createItem({
    required String type,
    required String category,
    required String title,
    required String description,
    required String location,
    required String originalLang,
    required DateTime dateLostFound,
  }) async {
    final response = await _dioClient.post(
      'lost-found',
      data: {
        'type': type,
        'category': category,
        'title': title,
        'description': description,
        'location': location,
        'originalLang': originalLang,
        'dateLostFound': dateLostFound.toUtc().toIso8601String(),
      },
    );

    final data = response.data;
    if (data is Map<String, dynamic>) {
      return LostFoundItem.fromJson(_unwrap(data));
    }
    if (data is Map) {
      return LostFoundItem.fromJson(_unwrap(Map<String, dynamic>.from(data)));
    }
    throw const UnknownAppException('Invalid Lost & Found response.');
  }

  Future<void> updateStatus(String id, String status) async {
    await _dioClient.patch(
      'lost-found/$id',
      data: {'status': status},
    );
  }

  Future<void> startClaim(String id) async {
    await _dioClient.post('lost-found/$id/claim');
  }

  Future<List<LostFoundMessage>> getMessages(String id) async {
    final response = await _dioClient.get('lost-found/$id/messages');
    final data = response.data;
    final List<dynamic> items;
    if (data is List) {
      items = data;
    } else if (data is Map && data['data'] is List) {
      items = data['data'] as List<dynamic>;
    } else if (data is Map && data['messages'] is List) {
      items = data['messages'] as List<dynamic>;
    } else {
      items = [];
    }

    return items
        .whereType<Map>()
        .map((m) => LostFoundMessage.fromJson(Map<String, dynamic>.from(m)))
        .toList();
  }

  Future<LostFoundMessage> sendMessage({
    required String id,
    required String body,
  }) async {
    final response = await _dioClient.post(
      'lost-found/$id/messages',
      data: {'type': 'TEXT', 'body': body},
    );

    final data = response.data;
    if (data is Map<String, dynamic>) {
      return LostFoundMessage.fromJson(_unwrap(data));
    }
    if (data is Map) {
      return LostFoundMessage.fromJson(
        _unwrap(Map<String, dynamic>.from(data)),
      );
    }
    throw const UnknownAppException('Invalid message response.');
  }

  static Map<String, dynamic> _unwrap(Map<String, dynamic> json) {
    final inner = json['data'];
    if (inner is Map) {
      return Map<String, dynamic>.from(inner);
    }
    return json;
  }
}

final lostFoundRepositoryProvider = Provider<LostFoundRepository>((ref) {
  return LostFoundRepository(ref.watch(dioClientProvider));
});