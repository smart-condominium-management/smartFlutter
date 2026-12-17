import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/maintenance_repository.dart';
import '../../data/models/maintenance_report.dart';

/// Loads maintenance reports submitted by the current resident.
final maintenanceHistoryProvider = FutureProvider<List<MaintenanceReport>>((
  ref,
) {
  return ref.watch(maintenanceRepositoryProvider).getMyReports();
});
