import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/network/dio_client.dart';
import 'models/payment.dart';

class PaymentRepository {
  PaymentRepository({required this._dioClient});

  final DioClient _dioClient;

  Future<Payment> submitPayment({
    required String referenceNumber,
    required String amount,
    required String method,
  }) async {
    // Contract §5.2: money is a 2-decimal string, e.g. "300.00".
    final normalizedAmount = _normalizeAmount(amount);

    final response = await _dioClient.post(
      'payments',
      data: {
        'referenceNumber': referenceNumber,
        'amount': normalizedAmount,
        'method': method,
      },
    );

    final data = response.data;

    if (data is Map<String, dynamic>) {
      return Payment.fromJson(_unwrap(data));
    }

    if (data is Map) {
      return Payment.fromJson(_unwrap(Map<String, dynamic>.from(data)));
    }

    throw const UnknownAppException(
      'Invalid payment response from the server.',
    );
  }

  Future<List<Payment>> getMyPayments({String? status}) async {
    final response = await _dioClient.get(
      'payments/me',
      queryParameters: {
        'status': ?status,
      },
    );

    final data = response.data;

    if (data is List) {
      return data
          .whereType<Map>()
          .map(
            (item) => Payment.fromJson(Map<String, dynamic>.from(item)),
          )
          .toList();
    }

    if (data is Map && data['data'] is List) {
      return (data['data'] as List)
          .whereType<Map>()
          .map(
            (item) => Payment.fromJson(Map<String, dynamic>.from(item)),
          )
          .toList();
    }

    throw const UnknownAppException(
      'Invalid payment history response from the server.',
    );
  }

  /// Ensures the amount is sent as a 2-decimal string ("300" -> "300.00",
  /// "300.5" -> "300.50", "300.00" -> "300.00").
  static String _normalizeAmount(String raw) {
    final trimmed = raw.trim();
    final value = double.tryParse(trimmed);

    if (value == null) {
      // Let the backend reject it as VALIDATION_ERROR rather than throwing
      // a client-side error the user cannot act on.
      return trimmed;
    }

    // Avoid floating-point drift by formatting from the parsed double with
    // a fixed precision of 2. For typical payment values this is exact.
    return value.toStringAsFixed(2);
  }

  /// Contract §5.5: single objects are returned directly, but tolerate a
  /// `{ "data": { ... } }` envelope defensively.
  static Map<String, dynamic> _unwrap(Map<String, dynamic> json) {
    final inner = json['data'];
    if (inner is Map) {
      return Map<String, dynamic>.from(inner);
    }
    return json;
  }
}

final paymentRepositoryProvider = Provider<PaymentRepository>((ref) {
  return PaymentRepository(dioClient: ref.watch(dioClientProvider));
});