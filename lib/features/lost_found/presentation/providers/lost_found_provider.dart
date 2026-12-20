import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/lost_found_repository.dart';
import '../../data/models/lost_found_item.dart';

final lostFoundListProvider = FutureProvider<List<LostFoundItem>>((ref) {
  return ref.watch(lostFoundRepositoryProvider).getItems();
});

final lostFoundDetailProvider =
    FutureProvider.family<LostFoundItem, String>((ref, id) {
  return ref.watch(lostFoundRepositoryProvider).getItem(id);
});

final lostFoundMessagesProvider =
    FutureProvider.family<List<LostFoundMessage>, String>((ref, id) {
  return ref.watch(lostFoundRepositoryProvider).getMessages(id);
});