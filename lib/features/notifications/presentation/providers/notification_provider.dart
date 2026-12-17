import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/auth_session.dart';
import '../../../../core/network/socket_service.dart';
import '../../data/models/notification_item.dart';
import '../../data/notification_repository.dart';

final notificationsProvider =
    FutureProvider<List<NotificationItem>>((ref) {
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

  final subscriptions = <VoidCallback>[
    socket.onEvent(SocketEvents.paymentApproved, (_) {
      ref.invalidate(notificationsProvider);
    }),
    socket.onEvent(SocketEvents.paymentRejected, (_) {
      ref.invalidate(notificationsProvider);
    }),
    socket.onEvent(SocketEvents.announcementPublished, (_) {
      ref.invalidate(notificationsProvider);
    }),
    socket.onEvent(SocketEvents.reportUpdated, (_) {
      ref.invalidate(notificationsProvider);
    }),
    socket.onEvent(SocketEvents.equbJoinDecided, (_) {
      ref.invalidate(notificationsProvider);
    }),
    socket.onEvent(SocketEvents.equbRoundDrawn, (_) {
      ref.invalidate(notificationsProvider);
    }),
    socket.onEvent(SocketEvents.iddirClaimUpdated, (_) {
      ref.invalidate(notificationsProvider);
    }),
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