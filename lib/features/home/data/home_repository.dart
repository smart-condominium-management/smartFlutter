
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_client.dart';
import 'models/resident_balance.dart';

class HomeRepository {
  HomeRepository({required this._dioClient});

  final DioClient _dioClient;

  Future<ResidentBalance> getResidentBalance() async {
    final response = await _dioClient.get(
      'residents/me/balance',
    );

    final data = response.data;

    if (data is Map<String, dynamic>) {
      return ResidentBalance.fromJson(data);
    }

    if (data is Map) {
      return ResidentBalance.fromJson(
        Map<String, dynamic>.from(data),
      );
    }

    throw const FormatException(
      'Invalid resident balance response from the server.',
    );
  }
}

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return HomeRepository(
    dioClient: ref.watch(dioClientProvider),
  );
});
