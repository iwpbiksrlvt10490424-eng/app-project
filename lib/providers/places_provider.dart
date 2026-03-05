import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'jobs_provider.dart';

/// jobsデータから自動生成する勤務地候補一覧
final placesProvider = Provider<List<String>>((ref) {
  final jobsAsync = ref.watch(jobsProvider);
  final jobs = jobsAsync.valueOrNull ?? [];
  final places = jobs.map((j) => j.place).toSet().toList()..sort();
  return places;
});
