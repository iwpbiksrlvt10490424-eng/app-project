import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'jobs_provider.dart';

final categoriesProvider = Provider<List<String>>((ref) {
  final jobsAsync = ref.watch(jobsProvider);
  final jobs = jobsAsync.valueOrNull ?? [];
  final categories = jobs.map((j) => j.category).toSet().toList()..sort();
  return categories;
});
