import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/payment_repository.dart';
import '../../data/models/payment.dart';

final paymentHistoryProvider = FutureProvider<List<Payment>>((ref) {
  return ref.watch(paymentRepositoryProvider).getMyPayments();
});

final filteredPaymentHistoryProvider =
    FutureProvider.family<List<Payment>, String?>((ref, status) {
  return ref
      .watch(paymentRepositoryProvider)
      .getMyPayments(status: status);
});