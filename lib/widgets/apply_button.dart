import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/jobs_provider.dart';
import '../providers/applied_jobs_provider.dart';
import '../theme/app_theme.dart';

class ApplyButton extends ConsumerStatefulWidget {
  const ApplyButton({
    super.key,
    required this.jobId,
    this.compact = false,
  });

  final String jobId;

  /// compact=true: カード内の小さいボタン / false: 詳細画面のフルボタン
  final bool compact;

  @override
  ConsumerState<ApplyButton> createState() => _ApplyButtonState();
}

class _ApplyButtonState extends ConsumerState<ApplyButton>
    with SingleTickerProviderStateMixin {
  bool _isProcessing = false;
  late final AnimationController _scaleController;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.93).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  Future<void> _handleTap() async {
    if (_isProcessing) return;

    HapticFeedback.lightImpact();
    await _scaleController.forward();
    await _scaleController.reverse();

    setState(() => _isProcessing = true);
    try {
      final isApplied =
          ref.read(appliedJobIdsProvider).contains(widget.jobId);
      if (isApplied) {
        await ref.read(jobsProvider.notifier).unapplyJob(widget.jobId);
      } else {
        await ref.read(jobsProvider.notifier).applyJob(widget.jobId);
        HapticFeedback.mediumImpact();
      }
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isApplied = ref.watch(appliedJobIdsProvider).contains(widget.jobId);

    return ScaleTransition(
      scale: _scaleAnimation,
      child: widget.compact
          ? _CompactButton(
              isApplied: isApplied,
              isProcessing: _isProcessing,
              onTap: _handleTap,
            )
          : _FullButton(
              isApplied: isApplied,
              isProcessing: _isProcessing,
              onTap: _handleTap,
            ),
    );
  }
}

class _CompactButton extends StatelessWidget {
  const _CompactButton({
    required this.isApplied,
    required this.isProcessing,
    required this.onTap,
  });

  final bool isApplied;
  final bool isProcessing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    if (isProcessing) {
      return SizedBox(
        width: 72,
        height: 34,
        child: Center(
          child: SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColors.primary,
            ),
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: isApplied ? AppColors.primary : Colors.transparent,
          border: Border.all(
            color: AppColors.primary,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          isApplied ? '取消' : '応募',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: isApplied ? Colors.white : AppColors.primary,
          ),
        ),
      ),
    );
  }
}

class _FullButton extends StatelessWidget {
  const _FullButton({
    required this.isApplied,
    required this.isProcessing,
    required this.onTap,
  });

  final bool isApplied;
  final bool isProcessing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: isApplied
          ? OutlinedButton(
              onPressed: isProcessing ? null : onTap,
              child: isProcessing
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('応募を取消す'),
            )
          : ElevatedButton(
              onPressed: isProcessing ? null : onTap,
              child: isProcessing
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text('この仕事に応募する'),
            ),
    );
  }
}
