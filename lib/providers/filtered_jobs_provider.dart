import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/job.dart';
import 'jobs_provider.dart';
import 'filter_provider.dart';

final filteredJobsProvider = Provider<AsyncValue<List<Job>>>((ref) {
  final jobsAsync = ref.watch(jobsProvider);
  final filter = ref.watch(filterProvider);

  return jobsAsync.whenData((jobs) {
    final filtered = _applyFilter(jobs, filter);
    return _applySort(filtered, filter.sortType);
  });
});

List<Job> _applyFilter(List<Job> jobs, FilterState filter) {
  return jobs.where((job) {
    if (filter.searchQuery.isNotEmpty) {
      final q = filter.searchQuery.toLowerCase();
      final match = job.title.toLowerCase().contains(q) ||
          job.place.toLowerCase().contains(q) ||
          job.category.toLowerCase().contains(q) ||
          job.description.toLowerCase().contains(q) ||
          job.tags.any((t) => t.toLowerCase().contains(q));
      if (!match) return false;
    }

    if (filter.selectedPlace.isNotEmpty && job.place != filter.selectedPlace) {
      return false;
    }

    if (filter.selectedCategory.isNotEmpty &&
        job.category != filter.selectedCategory) {
      return false;
    }

    if (job.pay < filter.minPay) return false;

    return true;
  }).toList();
}

List<Job> _applySort(List<Job> jobs, SortType sortType) {
  final sorted = List<Job>.from(jobs);
  switch (sortType) {
    case SortType.dateAsc:
      break; // モックデータの順序を維持
    case SortType.payDesc:
      sorted.sort((a, b) => b.pay.compareTo(a.pay));
    case SortType.popularityDesc:
      sorted.sort((a, b) => b.appliedCount.compareTo(a.appliedCount));
  }
  return sorted;
}
