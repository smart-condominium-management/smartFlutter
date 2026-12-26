import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/auth_session.dart';
import '../../../../core/network/socket_service.dart';
import '../../data/lost_found_repository.dart';
import '../../data/models/lost_found_item.dart';

final lostFoundListProvider = FutureProvider<List<LostFoundItem>>((ref) {
  return ref.watch(lostFoundRepositoryProvider).getItems();
});

final lostFoundDetailProvider = FutureProvider.family<LostFoundItem, String>((
  ref,
  id,
) {
  return ref.watch(lostFoundRepositoryProvider).getItem(id);
});

// New condo-wide chat provider.
final condoChatMessagesProvider = FutureProvider<List<ChatMessage>>((ref) {
  return ref.watch(lostFoundRepositoryProvider).getChatMessages();
});

// Old item-specific provider retained temporarily during migration.
final lostFoundMessagesProvider =
    FutureProvider.family<List<LostFoundMessage>, String>((ref, id) {
      return ref.watch(lostFoundRepositoryProvider).getMessages(id);
    });

/// Listens for Lost & Found and chat changes.
final lostFoundSocketListenerProvider = Provider<void>((ref) {
  final session = ref.watch(authSessionProvider);

  if (session != AuthSessionStatus.authenticated) {
    return;
  }

  final socket = ref.watch(socketServiceProvider);

  void refreshLostFound(dynamic data) {
    ref.invalidate(lostFoundListProvider);

    if (data is Map) {
      final id = data['id']?.toString();

      if (id != null && id.isNotEmpty) {
        ref.invalidate(lostFoundDetailProvider(id));
      }
    }
  }

  void refreshChat(dynamic data) {
    ref.invalidate(condoChatMessagesProvider);
  }

  final subscriptions = <VoidCallback>[
    socket.onEvent(SocketEvents.lostFoundCreated, refreshLostFound),
    socket.onEvent(SocketEvents.lostFoundUpdated, refreshLostFound),
    socket.onEvent(SocketEvents.chatMessage, refreshChat),
  ];

  final removeReconnect = socket.addReconnectListener(() {
    ref.invalidate(lostFoundListProvider);
    ref.invalidate(condoChatMessagesProvider);
  });

  ref.onDispose(() {
    for (final cancel in subscriptions) {
      cancel();
    }

    removeReconnect();
  });
});
