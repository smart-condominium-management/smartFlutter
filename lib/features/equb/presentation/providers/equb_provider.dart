import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/equb_repository.dart';
import '../../data/models/equb.dart';

final equbListProvider = FutureProvider<List<Equb>>((ref) {
  return ref.watch(equbRepositoryProvider).getEqubs();
});

final equbDetailProvider =
    FutureProvider.family<Equb, String>((ref, id) {
  return ref.watch(equbRepositoryProvider).getEqub(id);
});

final equbRoundsProvider =
    FutureProvider.family<List<EqubRound>, String>((ref, id) {
  return ref.watch(equbRepositoryProvider).getRounds(id);
});