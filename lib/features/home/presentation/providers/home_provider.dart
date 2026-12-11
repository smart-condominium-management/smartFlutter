
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/home_repository.dart';
import '../../data/models/resident_balance.dart';

final residentBalanceProvider = FutureProvider<ResidentBalance>((ref) {
  return ref.watch(homeRepositoryProvider).getResidentBalance();
});
