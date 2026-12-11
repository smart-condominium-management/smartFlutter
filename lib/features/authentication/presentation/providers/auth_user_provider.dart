import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/auth_user.dart';

class AuthUserNotifier extends Notifier<AuthUser?> {
  @override
  AuthUser? build() => null;

  void setUser(AuthUser user) {
    state = user;
  }

  void clearUser() {
    state = null;
  }
}

final authUserProvider =
    NotifierProvider<AuthUserNotifier, AuthUser?>(
  AuthUserNotifier.new,
);
