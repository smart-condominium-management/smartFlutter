
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/auth_repository.dart';

/// Checks whether a resident already has a valid session at app startup.
final authBootstrapProvider = FutureProvider<void>((ref) async {
  await ref.read(authRepositoryProvider).restoreSession();
});
