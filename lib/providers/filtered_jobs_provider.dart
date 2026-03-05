import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/job.dart';
import 'jobs_provider.dart';
import 'filter_provider.dart';

final filteredJobsProvider = Provider<AsyncValue<List<Job>>>((ref) {
  final jobsAsync = ref.watch(jobsProvider);
  final filter = ref.watch(filterProvider);

  return jobsAsync.whenData((jobs) => _applyFilter(jobs, filter));
});

List<Job> _applyFilter(List<Job> jobs, FilterState filter) {
  return jobs.where((job) {
    // キーワード検索
    if (filter.searchQuery.isNotEmpty) {
      final q = filter.searchQuery.toLowerCase();
      final match = job.title.toLowerCase().contains(q) ||
          job.place.toLowerCase().contains(q) ||
          job.category.toLowerCase().contains(q) ||
          job.description.toLowerCase().contains(q) ||
          job.tags.any((t) => t.toLowerCase().contains(q));
      if (!match) return false;
    }

    // 勤務地フィルタ
    if (filter.selectedPlace.isNotEmpty && job.place != filter.selectedPlace) {
      return false;
    }

    // 最低時給フィルタ
    if (job.pay < filter.minPay) return false;

    return true;
  }).toList();
}
