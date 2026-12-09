
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/storage_keys.dart';
import '../../../core/network/auth_session.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/storage/secure_storage_service.dart';
import 'models/auth_response.dart';
import 'models/auth_user.dart';

class AuthRepository {
  AuthRepository({
    required this._dioClient,
    required this._secureStorage,
    required this._onLoginSuccess,
    required this._onNoSession,
  });

  final DioClient _dioClient;
  final SecureStorageService _secureStorage;
  final void Function(bool mustChangePassword) _onLoginSuccess;
  final void Function() _onNoSession;

  /// Logs in a resident and securely stores the returned tokens.
  Future<AuthResponse> login({
    required String phoneNumber,
    required String password,
  }) async {
    final response = await _dioClient.post<Map<String, dynamic>>(
      'auth/login',
      data: {
        'phoneNumber': phoneNumber,
        'password': password,
      },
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

    _onLoginSuccess(authResponse.mustChangePassword);

    return authResponse;
  }

  /// Restores an existing resident session using the stored access token.
  Future<AuthUser?> restoreSession() async {
    final accessToken = await _secureStorage.read(
      StorageKeys.accessToken,
    );

    if (accessToken == null || accessToken.isEmpty) {
      _onNoSession();
      return null;
    }

    final response = await _dioClient.get<Map<String, dynamic>>(
      'auth/me',
    );

    final responseData = response.data;

    if (responseData == null) {
      throw const FormatException(
        'The current-user response was empty.',
      );
    }

    final user = AuthUser.fromJson(responseData);

    _onLoginSuccess(
      responseData['mustChangePassword'] == true,
    );

    return user;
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
      ref.read(authSessionProvider.notifier).setUnauthenticated();
    },
  );
});
