import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/network/dio_client.dart';
import 'models/lost_found_item.dart';

/// Message used by the new condo-wide chat API.
class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.content,
    this.senderId,
    this.senderName,
    this.createdAt,
    this.replyToId,
    this.lostFoundId,
  });

  final String id;
  final String content;
  final String? senderId;
  final String? senderName;
  final DateTime? createdAt;
  final String? replyToId;
  final String? lostFoundId;

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    final sender = json['sender'];

    return ChatMessage(
      id: json['id']?.toString() ?? '',
      content: json['content']?.toString() ?? '',
      senderId:
          json['senderId']?.toString() ??
          (sender is Map ? sender['id']?.toString() : null),
      senderName:
          json['senderName']?.toString() ??
          (sender is Map
              ? sender['fullName']?.toString() ?? sender['name']?.toString()
              : null),
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? ''),
      replyToId: json['replyToId']?.toString(),
      lostFoundId: json['lostFoundId']?.toString(),
    );
  }
}

class LostFoundRepository {
  LostFoundRepository(this._dioClient);

  final DioClient _dioClient;

  Future<List<LostFoundItem>> getItems({String? type, String? status}) async {
    final response = await _dioClient.get(
      'lost-found',
      queryParameters: {'type': ?type, 'status': ?status},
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
    await _dioClient.patch('lost-found/$id', data: {'status': status});
  }

  Future<void> startClaim(String id, {String? proofNote}) async {
    await _dioClient.post(
      'lost-found/$id/claim',
      data: {
        if (proofNote != null && proofNote.trim().isNotEmpty)
          'proofNote': proofNote.trim(),
      },
    );
  }

  // NEW: Get condo-wide chat messages.
  Future<List<ChatMessage>> getChatMessages({
    int page = 1,
    int limit = 50,
  }) async {
    final response = await _dioClient.get(
      'chat/messages',
      queryParameters: {'page': page, 'limit': limit},
    );

    final data = response.data;
    List<dynamic> items = [];

    if (data is List) {
      items = data;
    } else if (data is Map) {
      if (data['data'] is List) {
        items = data['data'] as List<dynamic>;
      } else if (data['messages'] is List) {
        items = data['messages'] as List<dynamic>;
      } else if (data['data'] is Map &&
          (data['data'] as Map)['messages'] is List) {
        items = (data['data'] as Map)['messages'] as List<dynamic>;
      }
    }

    return items
        .whereType<Map>()
        .map(
          (message) => ChatMessage.fromJson(Map<String, dynamic>.from(message)),
        )
        .toList();
  }

  // NEW: Send a condo-wide message.
  Future<ChatMessage> sendChatMessage({
    required String content,
    String? replyToId,
    String? lostFoundId,
  }) async {
    final response = await _dioClient.post(
      'chat/messages',
      data: {
        'content': content,
        'replyToId': ?replyToId,
        'lostFoundId': ?lostFoundId,
      },
    );

    final data = response.data;

    if (data is Map<String, dynamic>) {
      return ChatMessage.fromJson(_unwrap(data));
    }

    if (data is Map) {
      return ChatMessage.fromJson(_unwrap(Map<String, dynamic>.from(data)));
    }

    throw const UnknownAppException('Invalid chat message response.');
  }

  // OLD item-specific methods retained temporarily during migration.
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
