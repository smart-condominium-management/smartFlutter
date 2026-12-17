import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/iddir_repository.dart';
import '../../data/models/iddir.dart';

final iddirListProvider = FutureProvider<List<Iddir>>((ref) {
  return ref.watch(iddirRepositoryProvider).getIddirs();
});

final iddirDetailProvider =
    FutureProvider.family<Iddir, String>((ref, id) {
  return ref.watch(iddirRepositoryProvider).getIddir(id);
});

final iddirClaimsProvider =
    FutureProvider.family<List<IddirClaim>, String>((ref, id) {
  return ref.watch(iddirRepositoryProvider).getClaims(id);
});