import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../l10n/l10n.dart';
import '../constants/api_constants.dart';
import '../constants/app_constants.dart';
import '../errors/app_exception.dart';
import '../storage/secure_storage_service.dart';
import 'api_interceptors.dart';
import 'auth_session.dart';
import 'socket_service.dart';

/// Reusable HTTP client built on top of [Dio] and aligned with Smart
/// Condominium API Integration Contract v1.1.
class DioClient {
  DioClient({
    required SecureStorageService secureStorage,
    Dio? dio,
    Dio? refreshDio,
    String? baseUrl,
    LanguageCodeReader? readLanguageCode,
    IdempotencyKeyGenerator? generateIdempotencyKey,
    TokenRefreshedCallback? onTokensRefreshed,
    SessionCallback? onSessionExpired,
    SessionCallback? onPasswordChangeRequired,
    SessionCallback? onAccountNotVerified,
    SessionCallback? onAccountSuspended,
    List<Interceptor> extraInterceptors = const [],
  }) : _dio =
           dio ??
           Dio(
             BaseOptions(
               baseUrl: baseUrl ?? ApiConstants.resolvedBaseUrl,
               connectTimeout: AppConstants.connectTimeout,
               receiveTimeout: AppConstants.receiveTimeout,
               sendTimeout: AppConstants.sendTimeout,
               headers: Map<String, dynamic>.from(ApiConstants.defaultHeaders),
               responseType: ResponseType.json,
             ),
           ) {
    final languageReader =
        readLanguageCode ?? () => AppLocaleConfig.english.languageCode;
    _dio.interceptors.addAll([
      HeadersInterceptor(
        readLanguageCode: languageReader,
        generateIdempotencyKey: generateIdempotencyKey,
      ),
      AuthInterceptor(
        secureStorage: secureStorage,
        dio: _dio,
        refreshDio: refreshDio,
        readLanguageCode: languageReader,
        onTokensRefreshed: onTokensRefreshed,
        onSessionExpired: onSessionExpired,
        onPasswordChangeRequired: onPasswordChangeRequired,
        onAccountNotVerified: onAccountNotVerified,
        onAccountSuspended: onAccountSuspended,
      ),
      ...extraInterceptors,
      ErrorMappingInterceptor(),
    ]);
  }

  static const Uuid _uuid = Uuid();
  final Dio _dio;

  Dio get raw => _dio;

  bool get isConfigured => _dio.options.baseUrl.isNotEmpty;

  /// Generates a fresh UUID v4 for `Idempotency-Key` headers (Section 5.1).
  static String newIdempotencyKey() => _uuid.v4();

  /// Builds [Options] carrying an explicit `Idempotency-Key` header so callers
  /// can reuse the same key across user-initiated retries.
  static Options idempotencyOptions({String? key, Options? base}) {
    final headers = <String, dynamic>{
      ...?base?.headers,
      ApiConstants.headerIdempotencyKey: key ?? newIdempotencyKey(),
    };
    return (base ?? Options()).copyWith(headers: headers);
  }

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) => _execute(
    () => _dio.get<T>(
      path,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    ),
  );

  Future<Response<T>> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) => _execute(
    () => _dio.post<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    ),
  );

  /// Sends a `multipart/form-data` POST request (e.g. `POST /reports`) without
  /// forcing `application/json` content type.
  Future<Response<T>> postMultipart<T>(
    String path, {
    required FormData formData,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
  }) {
    final effectiveOptions = (options ?? Options()).copyWith(contentType: null);
    return _execute(
      () => _dio.post<T>(
        path,
        data: formData,
        queryParameters: queryParameters,
        options: effectiveOptions,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
      ),
    );
  }

  Future<Response<T>> put<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) => _execute(
    () => _dio.put<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    ),
  );

  Future<Response<T>> patch<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) => _execute(
    () => _dio.patch<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    ),
  );

  Future<Response<T>> delete<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) => _execute(
    () => _dio.delete<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    ),
  );

  Future<Response<T>> _execute<T>(Future<Response<T>> Function() call) async {
    if (!isConfigured) {
      throw const ConfigurationException(
        'API base URL is not configured. Provide API_BASE_URL via --dart-define.',
      );
    }
    try {
      return await call();
    } on DioException catch (err) {
      final error = err.error;
      if (error is AppException) {
        throw error;
      }
      throw ErrorMappingInterceptor.mapDioException(err);
    }
  }
}

final dioClientProvider = Provider<DioClient>((ref) {
  final storage = ref.watch(secureStorageServiceProvider);
  final socketService = ref.watch(socketServiceProvider);

  return DioClient(
    secureStorage: storage,
    readLanguageCode: () => ref.read(localeProvider).languageCode,
    onTokensRefreshed: (newAccessToken) {
      ref.read(authSessionProvider.notifier).setAuthenticated();
      if (socketService.isActive) {
        socketService.reconnectWithToken(newAccessToken);
      }
    },
    onSessionExpired: () {
      ref.read(authSessionProvider.notifier).setUnauthenticated();
      socketService.disconnect();
    },
    onPasswordChangeRequired: () {
      ref.read(authSessionProvider.notifier).setPasswordChangeRequired();
    },
    onAccountNotVerified: () {
      ref.read(authSessionProvider.notifier).setPendingVerification();
    },
    onAccountSuspended: () {
      ref.read(authSessionProvider.notifier).setSuspended();
    },
  );
});
