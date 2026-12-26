import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/storage_keys.dart';
import '../storage/secure_storage_service.dart';
import 'auth_session.dart';
import 'socket_service.dart';

final socketConnectionProvider = Provider<void>((ref) {
  final socketService = ref.watch(socketServiceProvider);
  final storage = ref.watch(secureStorageServiceProvider);

  var connectionRequest = 0;

  Future<void> connectSocket() async {
    final requestId = ++connectionRequest;

    try {
      final token = await storage.read(StorageKeys.accessToken);

      // Ignore outdated asynchronous connection requests.
      if (requestId != connectionRequest) return;

      if (token == null || token.isEmpty) {
        socketService.disconnect();
        return;
      }

      socketService.connect(accessToken: token);
    } catch (error) {
      if (requestId == connectionRequest) {
        socketService.disconnect();
      }
    }
  }

  ref.listen<AuthSessionStatus>(authSessionProvider, (previous, next) {
    if (next == AuthSessionStatus.authenticated) {
      unawaited(connectSocket());
    } else {
      connectionRequest++;
      socketService.disconnect();
    }
  });

  // Handle an already-authenticated session when this provider initializes.
  if (ref.read(authSessionProvider) == AuthSessionStatus.authenticated) {
    unawaited(connectSocket());
  }

  ref.onDispose(() {
    connectionRequest++;
  });
});
