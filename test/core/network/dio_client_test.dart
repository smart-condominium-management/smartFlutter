import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_condo_mang/core/constants/api_constants.dart';
import 'package:smart_condo_mang/core/constants/api_error_codes.dart';
import 'package:smart_condo_mang/core/constants/storage_keys.dart';
import 'package:smart_condo_mang/core/errors/app_exception.dart';
import 'package:smart_condo_mang/core/network/dio_client.dart';
import 'package:smart_condo_mang/core/network/socket_service.dart';
import 'package:smart_condo_mang/core/storage/secure_storage_service.dart';

class _InMemorySecureStorage extends SecureStorageService {
  final Map<String, String> _values = {};

  @override
  Future<String?> read(String key) async => _values[key];

  @override
  Future<void> write({required String key, required String value}) async {
    _values[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    _values.remove(key);
  }

  @override
  Future<void> clearAll() async {
    _values.clear();
  }
}

class _StubAdapter implements HttpClientAdapter {
  _StubAdapter(this._responder);

  final FutureOr<ResponseBody> Function(RequestOptions options) _responder;
  final List<RequestOptions> recordedRequests = [];

  RequestOptions? get lastOptions =>
      recordedRequests.isEmpty ? null : recordedRequests.last;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    recordedRequests.add(options);
    return await _responder(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _jsonResponse(Object body, int statusCode) {
  return ResponseBody.fromString(
    jsonEncode(body),
    statusCode,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );
}

void main() {
  group('ApiConstants', () {
    test('resolves local default URL and socket origin cleanly', () {
      expect(
        ApiConstants.resolveBaseUrl(
          ApiConstants.localBaseOrigin,
          ApiConstants.defaultApiBasePath,
        ),
        'http://localhost:4000/api/v1/',
      );
      expect(
        ApiConstants.resolveBaseUrl(
          'https://dev.example.com/api/v1',
          '/api/v1',
        ),
        'https://dev.example.com/api/v1/',
      );
      expect(
        ApiConstants.resolveSocketOrigin(
          socketUrlOverride: '',
          apiBaseUrl: 'https://dev.example.com/api/v1/',
        ),
        'https://dev.example.com',
      );
    });
  });

  group('Headers & public-route exclusions', () {
    test('attaches X-Client-App, dynamic Accept-Language, and excludes Authorization on public/auth routes', () async {
      final storage = _InMemorySecureStorage();
      await storage.write(key: StorageKeys.accessToken, value: 'tok-123');

      var activeLang = 'am';
      final adapter = _StubAdapter((_) => _jsonResponse({'ok': true}, 200));
      final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid/api/v1'))
        ..httpClientAdapter = adapter;

      final client = DioClient(
        secureStorage: storage,
        dio: dio,
        readLanguageCode: () => activeLang,
      );

      // Authenticated route
      await client.get<Map<String, dynamic>>('/residents/me/balance');
      expect(
        adapter.lastOptions?.headers[ApiConstants.headerClientApp],
        'flutter-resident',
      );
      expect(
        adapter.lastOptions?.headers[ApiConstants.headerAcceptLanguage],
        'am',
      );
      expect(
        adapter.lastOptions?.headers[ApiConstants.headerAuthorization],
        'Bearer tok-123',
      );

      // Switch language and hit public/auth routes
      activeLang = 'om';
      for (final path in [
        '/public/promotions',
        '/public/condos/CND-AYT-4821/units',
        '/auth/login',
        '/auth/register',
        '/auth/refresh',
      ]) {
        await client.get<Map<String, dynamic>>(path);
        expect(
          adapter.lastOptions?.headers[ApiConstants.headerAcceptLanguage],
          'om',
        );
        expect(
          adapter.lastOptions?.headers.containsKey(
            ApiConstants.headerAuthorization,
          ),
          isFalse,
          reason: 'Authorization must be omitted on $path',
        );
      }
    });

    test(
      'attaches UUID v4 Idempotency-Key on documented POST endpoints',
      () async {
        final storage = _InMemorySecureStorage();
        final adapter = _StubAdapter((_) => _jsonResponse({'id': 'p1'}, 201));
        final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid/api/v1'))
          ..httpClientAdapter = adapter;

        final client = DioClient(secureStorage: storage, dio: dio);

        for (final path in [
          '/payments',
          '/equbs/eq-1/join-requests',
          '/iddirs/id-1/claims',
        ]) {
          await client.post<Map<String, dynamic>>(path, data: {'x': 1});
          final key = adapter
              .lastOptions
              ?.headers[ApiConstants.headerIdempotencyKey]
              ?.toString();
          expect(key, isNotNull);
          expect(
            RegExp(
              r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
            ).hasMatch(key!),
            isTrue,
            reason: 'Expected UUID v4 Idempotency-Key for $path',
          );
        }

        // Preserves caller-provided key
        await client.post<Map<String, dynamic>>(
          '/payments',
          data: {'x': 1},
          options: DioClient.idempotencyOptions(key: 'custom-retry-key'),
        );
        expect(
          adapter.lastOptions?.headers[ApiConstants.headerIdempotencyKey],
          'custom-retry-key',
        );
      },
    );
  });

  group('Nested error parsing', () {
    test('parses nested error.code and error.details without exposing developer message as errorCode', () async {
      final storage = _InMemorySecureStorage();
      final adapter = _StubAdapter(
        (_) => _jsonResponse({
          'error': {
            'code': 'VALIDATION_ERROR',
            'message': 'Developer-readable internal text',
            'details': [
              {'field': 'amount', 'issue': 'must be greater than 0'},
            ],
          },
        }, 400),
      );
      final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid/api/v1'))
        ..httpClientAdapter = adapter;
      final client = DioClient(secureStorage: storage, dio: dio);

      await expectLater(
        client.post<Map<String, dynamic>>('/payments', data: {'amount': 0}),
        throwsA(
          isA<ValidationException>()
              .having((e) => e.statusCode, 'statusCode', 400)
              .having((e) => e.errorCode, 'errorCode', 'VALIDATION_ERROR')
              .having((e) => e.details, 'details', [
                const ValidationErrorDetail(
                  field: 'amount',
                  issue: 'must be greater than 0',
                ),
              ]),
        ),
      );
    });

    test(
      'handles 403 PASSWORD_CHANGE_REQUIRED and ACCOUNT_NOT_VERIFIED callbacks',
      () async {
        final storage = _InMemorySecureStorage();
        var passwordChangeTriggered = false;
        var notVerifiedTriggered = false;
        var codeToReturn = ApiErrorCodes.passwordChangeRequired;

        final adapter = _StubAdapter(
          (_) => _jsonResponse({
            'error': {'code': codeToReturn, 'message': 'dev'},
          }, 403),
        );
        final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid/api/v1'))
          ..httpClientAdapter = adapter;

        final client = DioClient(
          secureStorage: storage,
          dio: dio,
          onPasswordChangeRequired: () => passwordChangeTriggered = true,
          onAccountNotVerified: () => notVerifiedTriggered = true,
        );

        await expectLater(
          client.get<Map<String, dynamic>>('/residents/me/balance'),
          throwsA(
            isA<ForbiddenException>().having(
              (e) => e.errorCode,
              'errorCode',
              ApiErrorCodes.passwordChangeRequired,
            ),
          ),
        );
        expect(passwordChangeTriggered, isTrue);

        codeToReturn = ApiErrorCodes.accountNotVerified;
        await expectLater(
          client.post<Map<String, dynamic>>('/auth/login', data: {}),
          throwsA(
            isA<ForbiddenException>().having(
              (e) => e.errorCode,
              'errorCode',
              ApiErrorCodes.accountNotVerified,
            ),
          ),
        );
        expect(notVerifiedTriggered, isTrue);
      },
    );
  });

  group('Single-flight token rotation & retry', () {
    test('coalesces concurrent 401 TOKEN_EXPIRED refreshes, rotates both tokens, and retries once', () async {
      final storage = _InMemorySecureStorage();
      await storage.write(key: StorageKeys.accessToken, value: 'expired-acc');
      await storage.write(key: StorageKeys.refreshToken, value: 'old-ref');

      var refreshCalls = 0;
      String? rotatedSocketToken;
      final adapter = _StubAdapter((options) async {
        if (options.path == '/auth/refresh') {
          refreshCalls++;
          expect(
            options.headers.containsKey(ApiConstants.headerAuthorization),
            isFalse,
          );
          expect(options.data, {'refreshToken': 'old-ref'});
          await Future<void>.delayed(const Duration(milliseconds: 20));
          return _jsonResponse({
            'accessToken': 'new-acc',
            'refreshToken': 'new-ref',
          }, 200);
        }

        final auth = options.headers[ApiConstants.headerAuthorization];
        if (auth == 'Bearer new-acc') {
          return _jsonResponse({'path': options.path, 'ok': true}, 200);
        }

        return _jsonResponse({
          'error': {'code': 'TOKEN_EXPIRED', 'message': 'jwt expired'},
        }, 401);
      });

      final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid/api/v1'))
        ..httpClientAdapter = adapter;

      final client = DioClient(
        secureStorage: storage,
        dio: dio,
        onTokensRefreshed: (token) => rotatedSocketToken = token,
      );

      final results = await Future.wait([
        client.get<Map<String, dynamic>>('/residents/me/balance'),
        client.get<Map<String, dynamic>>('/notifications'),
      ]);

      expect(refreshCalls, 1);
      expect(results[0].data?['ok'], isTrue);
      expect(results[1].data?['ok'], isTrue);
      expect(await storage.read(StorageKeys.accessToken), 'new-acc');
      expect(await storage.read(StorageKeys.refreshToken), 'new-ref');
      expect(rotatedSocketToken, 'new-acc');
    });

    test('retries at most once on persistent TOKEN_EXPIRED and clears session without looping', () async {
      final storage = _InMemorySecureStorage();
      await storage.write(key: StorageKeys.accessToken, value: 'expired-acc');
      await storage.write(key: StorageKeys.refreshToken, value: 'old-ref');

      var refreshCalls = 0;
      var protectedCalls = 0;
      var sessionExpiredCalls = 0;

      final adapter = _StubAdapter((options) {
        if (options.path == '/auth/refresh') {
          refreshCalls++;
          return _jsonResponse({
            'accessToken': 'still-bad-acc',
            'refreshToken': 'new-ref',
          }, 200);
        }
        protectedCalls++;
        return _jsonResponse({
          'error': {'code': 'TOKEN_EXPIRED', 'message': 'still expired'},
        }, 401);
      });

      final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid/api/v1'))
        ..httpClientAdapter = adapter;

      final client = DioClient(
        secureStorage: storage,
        dio: dio,
        onSessionExpired: () => sessionExpiredCalls++,
      );

      await expectLater(
        client.get<Map<String, dynamic>>('/residents/me/balance'),
        throwsA(
          isA<UnauthorizedException>().having(
            (e) => e.errorCode,
            'errorCode',
            ApiErrorCodes.tokenExpired,
          ),
        ),
      );

      expect(refreshCalls, 1);
      expect(protectedCalls, 2); // initial + 1 retry only
      expect(sessionExpiredCalls, 1);
      expect(await storage.read(StorageKeys.accessToken), isNull);
      expect(await storage.read(StorageKeys.refreshToken), isNull);
    });

    test(
      'clears session on 401 UNAUTHORIZED without calling refresh',
      () async {
        final storage = _InMemorySecureStorage();
        await storage.write(key: StorageKeys.accessToken, value: 'acc');
        await storage.write(key: StorageKeys.refreshToken, value: 'ref');

        var refreshCalls = 0;
        var sessionCleared = false;
        final adapter = _StubAdapter((options) {
          if (options.path == '/auth/refresh') {
            refreshCalls++;
          }
          return _jsonResponse({
            'error': {'code': 'UNAUTHORIZED', 'message': 'invalid token'},
          }, 401);
        });

        final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid/api/v1'))
          ..httpClientAdapter = adapter;

        final client = DioClient(
          secureStorage: storage,
          dio: dio,
          onSessionExpired: () => sessionCleared = true,
        );

        await expectLater(
          client.get<Map<String, dynamic>>('/auth/me'),
          throwsA(
            isA<UnauthorizedException>().having(
              (e) => e.errorCode,
              'errorCode',
              ApiErrorCodes.unauthorized,
            ),
          ),
        );

        expect(refreshCalls, 0);
        expect(sessionCleared, isTrue);
        expect(await storage.read(StorageKeys.accessToken), isNull);
        expect(await storage.read(StorageKeys.refreshToken), isNull);
      },
    );
  });

  group('Multipart requests', () {
    test('postMultipart sends FormData with multipart/form-data and does not force application/json', () async {
      final storage = _InMemorySecureStorage();
      await storage.write(key: StorageKeys.accessToken, value: 'tok-123');

      final adapter = _StubAdapter((_) => _jsonResponse({'id': 'rep-1'}, 201));
      final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid/api/v1'))
        ..httpClientAdapter = adapter;

      final client = DioClient(secureStorage: storage, dio: dio);
      final formData = FormData.fromMap({
        'title': 'Leaking pipe',
        'description': 'Water pooling beside the sink',
        'originalLang': 'en',
        'image': MultipartFile.fromBytes([1, 2, 3, 4], filename: 'pipe.jpg'),
      });

      final response = await client.postMultipart<Map<String, dynamic>>(
        '/reports',
        formData: formData,
      );

      expect(response.data?['id'], 'rep-1');
      final contentType = adapter.lastOptions?.contentType ?? '';
      final headerContentType =
          adapter.lastOptions?.headers[Headers.contentTypeHeader]?.toString() ??
          '';
      expect(contentType.contains('application/json'), isFalse);
      expect(
        headerContentType.startsWith('multipart/form-data; boundary='),
        isTrue,
      );
      expect(
        adapter.lastOptions?.headers[ApiConstants.headerAuthorization],
        'Bearer tok-123',
      );
    });
  });

  group('SocketEventDeduplicator', () {
    test('accepts first event id and ignores duplicate event ids', () {
      final deduplicator = SocketEventDeduplicator(maxEntries: 3);

      expect(
        deduplicator.shouldProcess({'id': 'evt-1', 'amount': '100.00'}),
        isTrue,
      );
      expect(
        deduplicator.shouldProcess({'id': 'evt-1', 'amount': '100.00'}),
        isFalse,
      );
      expect(deduplicator.shouldProcess({'id': 'evt-2'}), isTrue);
      expect(deduplicator.shouldProcess({'id': 'evt-3'}), isTrue);
      expect(deduplicator.shouldProcess({'id': 'evt-4'}), isTrue);
      // evt-1 evicted after maxEntries=3
      expect(deduplicator.shouldProcess({'id': 'evt-1'}), isTrue);
    });
  });
}
