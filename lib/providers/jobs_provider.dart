import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/job.dart';
import '../repositories/job_repository.dart';
import 'applied_jobs_provider.dart';

class JobsNotifier extends AsyncNotifier<List<Job>> {
  @override
  Future<List<Job>> build() async {
    return ref.read(jobRepositoryProvider).fetchJobs();
  }

  Future<void> applyJob(String jobId) async {
    final current = state.requireValue;
    // 楽観的更新：即座にUIに反映
    state = AsyncData(
      current
          .map((job) => job.id == jobId
              ? job.copyWith(appliedCount: job.appliedCount + 1)
              : job)
          .toList(),
    );
    ref.read(appliedJobIdsProvider.notifier).apply(jobId);
  }

  Future<void> unapplyJob(String jobId) async {
    final current = state.requireValue;
    state = AsyncData(
      current
          .map((job) => job.id == jobId
              ? job.copyWith(
                  appliedCount: (job.appliedCount - 1).clamp(0, 99999))
              : job)
          .toList(),
    );
    ref.read(appliedJobIdsProvider.notifier).unapply(jobId);
  }
}

final jobsProvider = AsyncNotifierProvider<JobsNotifier, List<Job>>(
  JobsNotifier.new,
);
