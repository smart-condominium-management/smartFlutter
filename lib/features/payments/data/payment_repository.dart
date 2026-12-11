
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
    final response = await _dioClient.post(
      'payments',
      data: {
        'referenceNumber': referenceNumber,
        'amount': amount,
        'method': method,
      },
    );

    final data = response.data;

    if (data is Map<String, dynamic>) {
      return Payment.fromJson(data);
    }

    if (data is Map) {
      return Payment.fromJson(
        Map<String, dynamic>.from(data),
      );
    }

    throw const FormatException(
      'Invalid payment response from the server.',
    );
  }

  Future<List<Payment>> getMyPayments({
    String? status,
  }) async {
    final response = await _dioClient.get(
      'payments/me',
      queryParameters: {
        ...?status == null ? null : {'status': status},
      },
    );

    final data = response.data;

    if (data is List) {
      return data
          .map(
            (item) => Payment.fromJson(
              Map<String, dynamic>.from(item as Map),
            ),
          )
          .toList();
    }

    if (data is Map && data['data'] is List) {
      return (data['data'] as List)
          .map(
            (item) => Payment.fromJson(
              Map<String, dynamic>.from(item as Map),
            ),
          )
          .toList();
    }

    throw const FormatException(
      'Invalid payment history response from the server.',
    );
  }
}

final paymentRepositoryProvider = Provider<PaymentRepository>((ref) {
  return PaymentRepository(
    dioClient: ref.watch(dioClientProvider),
  );
});