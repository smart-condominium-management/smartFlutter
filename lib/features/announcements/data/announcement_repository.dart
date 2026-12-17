import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_client.dart';
import 'models/announcement.dart';

class AnnouncementRepository {
  AnnouncementRepository(this._dioClient);

  final DioClient _dioClient;

  Future<List<Announcement>> getAnnouncements({
    int page = 1,
    int limit = 20,
    String lang = 'en',
    String? type,
    bool? pinned,
  }) async {
    final queryParameters = <String, dynamic>{
      'page': page,
      'limit': limit,
      'lang': lang,
      'type': ?type,
      'pinned': ?pinned,
    };

    final response = await _dioClient.get(
      'announcements',
      queryParameters: queryParameters,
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
          (item) => Announcement.fromJson(
            Map<String, dynamic>.from(item),
          ),
        )
        .toList();
  }

  Future<void> markAsRead(String announcementId) async {
    await _dioClient.post(
      'announcements/$announcementId/read',
    );
  }
}

final announcementRepositoryProvider =
    Provider<AnnouncementRepository>((ref) {
  return AnnouncementRepository(ref.watch(dioClientProvider));
});