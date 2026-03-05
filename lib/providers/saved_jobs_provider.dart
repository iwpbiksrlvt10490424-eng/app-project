import 'package:flutter_riverpod/flutter_riverpod.dart';

class SavedJobsNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => {};

  void toggle(String jobId) {
    state = state.contains(jobId)
        ? state.difference({jobId})
        : {...state, jobId};
  }

  bool isSaved(String jobId) => state.contains(jobId);
}

final savedJobsProvider = NotifierProvider<SavedJobsNotifier, Set<String>>(
  SavedJobsNotifier.new,
);
