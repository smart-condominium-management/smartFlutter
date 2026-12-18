import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/storage_keys.dart';
import '../../../core/network/auth_session.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/storage/secure_storage_service.dart';
import '../presentation/providers/auth_user_provider.dart';
import 'models/auth_response.dart';
import 'models/auth_user.dart';

class AuthRepository {
  AuthRepository({
    required this._dioClient,
    required this._secureStorage,
    required this._onLoginSuccess,
    required this._onNoSession,
    required this._onUserLoaded,
  });

  final DioClient _dioClient;
  final SecureStorageService _secureStorage;
  final void Function(bool mustChangePassword) _onLoginSuccess;
  final void Function() _onNoSession;
  final void Function(AuthUser user) _onUserLoaded;

  Future<AuthResponse> login({
    required String phoneNumber,
    required String password,
  }) async {
    final response = await _dioClient.post<Map<String, dynamic>>(
      'auth/login',
      data: {'phoneNumber': phoneNumber, 'password': password},
    );

    final responseData = response.data;

    if (responseData == null) {
      throw const FormatException('The login response was empty.');
    }

    final authResponse = AuthResponse.fromJson(responseData);

    await _secureStorage.write(
      key: StorageKeys.accessToken,
      value: authResponse.accessToken,
    );

    await _secureStorage.write(
      key: StorageKeys.refreshToken,
      value: authResponse.refreshToken,
    );

    _onUserLoaded(authResponse.user);
    _onLoginSuccess(authResponse.mustChangePassword);

    return authResponse;
  }

  Future<AuthUser?> restoreSession() async {
    final accessToken = await _secureStorage.read(StorageKeys.accessToken);

    if (accessToken == null || accessToken.isEmpty) {
      _onNoSession();
      return null;
    }

    final response = await _dioClient.get<Map<String, dynamic>>('auth/me');

    final responseData = response.data;

    if (responseData == null) {
      throw const FormatException('The current-user response was empty.');
    }

    final user = AuthUser.fromJson(responseData);

    _onUserLoaded(user);
    _onLoginSuccess(responseData['mustChangePassword'] == true);

    return user;
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await _dioClient.post<dynamic>(
      'auth/change-password',
      data: {'currentPassword': currentPassword, 'newPassword': newPassword},
    );

    _onLoginSuccess(false);
  }

  Future<void> logout() async {
    final refreshToken = await _secureStorage.read(StorageKeys.refreshToken);

    try {
      if (refreshToken != null && refreshToken.isNotEmpty) {
        await _dioClient.post<dynamic>(
          'auth/logout',
          data: {'refreshToken': refreshToken},
        );
      }
    } catch (_) {
      // Logout must always succeed locally even if the server call fails.
    }

    await _secureStorage.delete(StorageKeys.accessToken);
    await _secureStorage.delete(StorageKeys.refreshToken);
    _onNoSession();
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    dioClient: ref.watch(dioClientProvider),
    secureStorage: ref.watch(secureStorageServiceProvider),
    onLoginSuccess: (mustChangePassword) {
      final session = ref.read(authSessionProvider.notifier);

      if (mustChangePassword) {
        session.setPasswordChangeRequired();
      } else {
        session.setAuthenticated();
      }
    },
    onNoSession: () {
      ref.read(authUserProvider.notifier).clearUser();
      ref.read(authSessionProvider.notifier).setUnauthenticated();
    },
    onUserLoaded: (user) {
      ref.read(authUserProvider.notifier).setUser(user);
    },
  );
});