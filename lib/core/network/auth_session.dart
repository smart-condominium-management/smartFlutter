import 'package:flutter_riverpod/flutter_riverpod.dart';

/// High-level resident authentication session status derived from API responses
/// (Contract Sections 7.3, 7.4, 20).
enum AuthSessionStatus {
  unknown,
  unauthenticated,
  authenticated,
  pendingVerification,
  passwordChangeRequired,
  suspended,
}

/// Riverpod notifier tracking session state transitions triggered by network
/// interceptors (e.g., `401 UNAUTHORIZED`, `403 PASSWORD_CHANGE_REQUIRED`,
/// `403 ACCOUNT_NOT_VERIFIED`).
class AuthSessionNotifier extends Notifier<AuthSessionStatus> {
  @override
  AuthSessionStatus build() => AuthSessionStatus.unknown;

  void setAuthenticated() => state = AuthSessionStatus.authenticated;

  void setUnauthenticated() => state = AuthSessionStatus.unauthenticated;

  void setPendingVerification() =>
      state = AuthSessionStatus.pendingVerification;

  void setPasswordChangeRequired() =>
      state = AuthSessionStatus.passwordChangeRequired;

  void setSuspended() => state = AuthSessionStatus.suspended;
}

final authSessionProvider =
    NotifierProvider<AuthSessionNotifier, AuthSessionStatus>(
      AuthSessionNotifier.new,
    );
