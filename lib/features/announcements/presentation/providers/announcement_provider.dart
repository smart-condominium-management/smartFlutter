import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/l10n.dart';
import '../../data/announcement_repository.dart';
import '../../data/models/announcement.dart';

final announcementsProvider =
    FutureProvider<List<Announcement>>((ref) {
  final languageCode = ref.watch(localeProvider).languageCode;

  return ref.watch(announcementRepositoryProvider).getAnnouncements(
        lang: languageCode,
      );
});