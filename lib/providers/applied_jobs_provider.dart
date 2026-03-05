import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppliedJobsNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => {};

  void apply(String jobId) {
    state = {...state, jobId};
  }

  void unapply(String jobId) {
    state = state.difference({jobId});
  }

  bool isApplied(String jobId) => state.contains(jobId);
}

final appliedJobIdsProvider =
    NotifierProvider<AppliedJobsNotifier, Set<String>>(
  AppliedJobsNotifier.new,
);
