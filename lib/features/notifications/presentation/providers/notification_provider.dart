import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/auth_session.dart';
import '../../../../core/network/socket_service.dart';
import '../../data/models/notification_item.dart';
import '../../data/notification_repository.dart';

final notificationsProvider = FutureProvider<List<NotificationItem>>((ref) {
  return ref.watch(notificationRepositoryProvider).getNotifications();
});

final unreadNotificationCountProvider = Provider<int>((ref) {
  final async = ref.watch(notificationsProvider);

  return async.maybeWhen(
    data: (items) => items.where((item) => !item.isRead).length,
    orElse: () => 0,
  );
});

final notificationSocketListenerProvider = Provider<void>((ref) {
  final session = ref.watch(authSessionProvider);

  if (session != AuthSessionStatus.authenticated) {
    return;
  }

  final socket = ref.watch(socketServiceProvider);

  void refreshNotifications(dynamic _) {
    ref.invalidate(notificationsProvider);
  }

  final subscriptions = <VoidCallback>[
    socket.onEvent(SocketEvents.paymentApproved, refreshNotifications),
    socket.onEvent(SocketEvents.paymentRejected, refreshNotifications),
    socket.onEvent(SocketEvents.announcementPublished, refreshNotifications),
    socket.onEvent(SocketEvents.reportUpdated, refreshNotifications),
    socket.onEvent(SocketEvents.equbJoinDecided, refreshNotifications),
    socket.onEvent(SocketEvents.equbRoundDrawn, refreshNotifications),
    socket.onEvent(SocketEvents.iddirClaimUpdated, refreshNotifications),

    // Lost & Found events
    socket.onEvent(SocketEvents.lostFoundCreated, refreshNotifications),
    socket.onEvent(SocketEvents.lostFoundUpdated, refreshNotifications),

    // Private chat messages
    socket.onEvent(SocketEvents.chatMessage, refreshNotifications),
  ];

  final removeReconnect = socket.addReconnectListener(() {
    ref.invalidate(notificationsProvider);
  });

  ref.onDispose(() {
    for (final cancel in subscriptions) {
      cancel();
    }

    removeReconnect();
  });
});
