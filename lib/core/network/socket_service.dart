import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

import '../constants/api_constants.dart';
import '../errors/app_exception.dart';

/// Documented Socket.IO event names (Contract Section 12.3).
class SocketEvents {
  SocketEvents._();

  static const String paymentApproved = 'payment:approved';
  static const String paymentRejected = 'payment:rejected';
  static const String announcementPublished = 'announcement:published';
  static const String reportUpdated = 'report:updated';
  static const String equbJoinRequested = 'equb:join_requested';
  static const String equbJoinDecided = 'equb:join_decided';
  static const String equbRoundOpened = 'equb:round_opened';
  static const String equbRoundDrawn = 'equb:round_drawn';
  static const String equbPayoutReady = 'equb:payout_ready';
  static const String iddirJoinRequested = 'iddir:join_requested';
  static const String iddirClaimUpdated = 'iddir:claim_updated';
  static const String roomListed = 'room:listed';
  static const String roomUpdated = 'room:updated';
  static const String lostFoundCreated = 'lostfound:created';
  static const String lostFoundUpdated = 'lostfound:updated';
  static const String chatMessage = 'chat:message';
  static const String promotionPublished = 'promotion:published';
}

/// Deduplicates Socket.IO events using the documented `id` field
/// (Contract Section 12.4: "Every event has an id. Clients ignore an event id
/// they have already shown.").
class SocketEventDeduplicator {
  SocketEventDeduplicator({this.maxEntries = 500});

  final int maxEntries;
  final ListQueue<String> _order = ListQueue<String>();
  final Set<String> _seenIds = <String>{};

  /// Returns `true` if the event should be processed, `false` if its `id` was
  /// already seen.
  bool shouldProcess(Object? payload) {
    if (payload is! Map) {
      return true;
    }
    final rawId = payload['id'];
    if (rawId is! String || rawId.isEmpty) {
      return true;
    }
    if (_seenIds.contains(rawId)) {
      return false;
    }
    _seenIds.add(rawId);
    _order.addLast(rawId);
    while (_order.length > maxEntries) {
      final oldest = _order.removeFirst();
      _seenIds.remove(oldest);
    }
    return true;
  }

  void clear() {
    _order.clear();
    _seenIds.clear();
  }
}

typedef SocketConnectErrorCallback = void Function(Object? error);
typedef SocketEventHandler = void Function(dynamic data);

/// Real-time Socket.IO connection manager aligned with Contract Section 12.
class SocketService {
  SocketService({SocketEventDeduplicator? deduplicator})
    : _deduplicator = deduplicator ?? SocketEventDeduplicator();

  final SocketEventDeduplicator _deduplicator;
  final Map<String, List<SocketEventHandler>> _listeners = {};
  final List<VoidCallback> _reconnectCallbacks = [];

  final Set<String> _attachedSocketEvents = <String>{};

  io.Socket? _socket;
  String? _activeOrigin;
  bool _wasConnectedOnce = false;
  SocketConnectErrorCallback? _onUnauthorizedHandshake;

  bool get isConnected => _socket?.connected ?? false;
  bool get isActive => _socket != null;

  /// Connects using `API_ORIGIN`, path `/socket.io`, and `{ token: accessToken }`
  /// when authenticated or `{}` for the public room (Section 12.1).
  void connect({
    String? accessToken,
    String? origin,
    SocketConnectErrorCallback? onUnauthorizedHandshake,
  }) {
    final targetOrigin = origin ?? ApiConstants.resolvedSocketOrigin;
    if (targetOrigin.isEmpty) {
      throw const ConfigurationException(
        'Socket origin is not configured. Provide API_BASE_URL or SOCKET_URL.',
      );
    }

    disconnect(clearListeners: false);
    _activeOrigin = targetOrigin;
    _onUnauthorizedHandshake = onUnauthorizedHandshake;

    final authPayload = accessToken != null && accessToken.isNotEmpty
        ? <String, dynamic>{'token': accessToken}
        : <String, dynamic>{};

    final options = io.OptionBuilder()
        .setPath(ApiConstants.socketPath)
        .setTransports(['websocket'])
        .setAuth(authPayload)
        .disableAutoConnect()
        .build();

    final socket = io.io(targetOrigin, options);
    _attachCoreHandlers(socket);
    _attachRegisteredListeners(socket);

    _socket = socket;
    socket.connect();
  }

  /// Reconnects an active socket using the newly rotated [newAccessToken]
  /// (Contract Section 12.1).
  void reconnectWithToken(String newAccessToken) {
    final targetOrigin = _activeOrigin ?? ApiConstants.resolvedSocketOrigin;
    if (targetOrigin.isEmpty) {
      return;
    }
    connect(
      accessToken: newAccessToken,
      origin: targetOrigin,
      onUnauthorizedHandshake: _onUnauthorizedHandshake,
    );
  }

  /// Registers a callback invoked on every reconnect so screens can refetch
  /// REST lists (Contract Section 12.1).
  VoidCallback addReconnectListener(VoidCallback callback) {
    _reconnectCallbacks.add(callback);
    return () => _reconnectCallbacks.remove(callback);
  }

  /// Subscribes to a Socket.IO event with automatic `id`-based deduplication.
  VoidCallback onEvent(String event, SocketEventHandler handler) {
    final list = _listeners.putIfAbsent(event, () => []);
    list.add(handler);
    final socket = _socket;
    if (socket != null && _attachedSocketEvents.add(event)) {
      socket.on(event, (data) => _dispatchEvent(event, data));
    }
    return () {
      list.remove(handler);
      if (list.isEmpty) {
        _listeners.remove(event);
      }
    };
  }

  void _attachCoreHandlers(io.Socket socket) {
    socket.onConnect((_) {
      if (_wasConnectedOnce) {
        for (final cb in List<VoidCallback>.from(_reconnectCallbacks)) {
          cb();
        }
      }
      _wasConnectedOnce = true;
    });

    socket.onReconnect((_) {
      for (final cb in List<VoidCallback>.from(_reconnectCallbacks)) {
        cb();
      }
    });

    socket.onConnectError((error) {
      final text = error?.toString() ?? '';
      if (text.contains('UNAUTHORIZED')) {
        _onUnauthorizedHandshake?.call(error);
      }
    });
  }

  void _attachRegisteredListeners(io.Socket socket) {
    _attachedSocketEvents.clear();
    for (final event in _listeners.keys) {
      if (_attachedSocketEvents.add(event)) {
        socket.on(event, (data) => _dispatchEvent(event, data));
      }
    }
  }

  void _dispatchEvent(String event, dynamic data) {
    if (!_deduplicator.shouldProcess(data)) {
      return;
    }
    final handlers = List<SocketEventHandler>.from(
      _listeners[event] ?? const [],
    );
    for (final handler in handlers) {
      handler(data);
    }
  }

  void disconnect({bool clearListeners = true}) {
    _socket?.disconnect();
    _socket?.dispose();
    _socket = null;
    _attachedSocketEvents.clear();
    _wasConnectedOnce = false;
    if (clearListeners) {
      _listeners.clear();
      _reconnectCallbacks.clear();
      _deduplicator.clear();
      _activeOrigin = null;
      _onUnauthorizedHandshake = null;
    }
  }
}

final socketServiceProvider = Provider<SocketService>((ref) {
  final service = SocketService();
  ref.onDispose(service.disconnect);
  return service;
});
