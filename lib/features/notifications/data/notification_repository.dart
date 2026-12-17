import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_client.dart';
import 'models/notification_item.dart';

class NotificationRepository {
  NotificationRepository(this._dioClient);

  final DioClient _dioClient;

  Future<List<NotificationItem>> getNotifications({
    int page = 1,
    int limit = 20,
    bool? unreadOnly,
  }) async {
    final response = await _dioClient.get(
      'notifications',
      queryParameters: {
        'page': page,
        'limit': limit,
        'unreadOnly': ?unreadOnly,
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
        .map(
          (item) => NotificationItem.fromJson(
            Map<String, dynamic>.from(item),
          ),
        )
        .toList();
  }

  Future<void> markAsRead(String notificationId) async {
    await _dioClient.patch('notifications/$notificationId/read');
  }

  Future<void> markAllAsRead() async {
    await _dioClient.post('notifications/read-all');
  }
}

final notificationRepositoryProvider =
    Provider<NotificationRepository>((ref) {
  return NotificationRepository(ref.watch(dioClientProvider));
});