import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/job.dart';
import '../providers/jobs_provider.dart';
import '../providers/applied_jobs_provider.dart';
import '../providers/saved_jobs_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/apply_button.dart';

// jobsProviderから最新のJobを参照するfamilyプロバイダ
final jobByIdProvider = Provider.family<Job?, String>((ref, jobId) {
  final jobs = ref.watch(jobsProvider).valueOrNull ?? [];
  for (final job in jobs) {
    if (job.id == jobId) return job;
  }
  return null;
});

class JobDetailScreen extends ConsumerWidget {
  const JobDetailScreen({super.key, required this.jobId});

  final String jobId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final job = ref.watch(jobByIdProvider(jobId));

    if (job == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(
          child: Text(
            '求人が見つかりません',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
      );
    }

    final categoryColor = AppColors.getCategoryColor(job.category);
    final isApplied = ref.watch(appliedJobIdsProvider).contains(jobId);
    final isSaved = ref.watch(savedJobsProvider).contains(jobId);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: categoryColor,
            foregroundColor: Colors.white,
            iconTheme: const IconThemeData(color: Colors.white),
            title: Text(
              job.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
              overflow: TextOverflow.ellipsis,
            ),
            actions: [
              IconButton(
                icon: Icon(
                  isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                  color: Colors.white,
                ),
                onPressed: () {
                  HapticFeedback.lightImpact();
                  ref.read(savedJobsProvider.notifier).toggle(jobId);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(isSaved ? 'お気に入りから削除しました' : 'お気に入りに追加しました'),
                      behavior: SnackBarBehavior.floating,
                      duration: const Duration(seconds: 2),
                      backgroundColor: AppColors.textPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                },
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.pin,
              background: Container(
                color: categoryColor,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 56), // AppBarの高さ分
                    Text(job.emoji, style: const TextStyle(fontSize: 72)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        job.category,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: _JobDetailContent(job: job, isApplied: isApplied),
          ),
        ],
      ),
      bottomNavigationBar: _ApplyBar(jobId: jobId, isApplied: isApplied),
    );
  }
}

class _JobDetailContent extends StatelessWidget {
  const _JobDetailContent({required this.job, required this.isApplied});

  final Job job;
  final bool isApplied;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 基本情報カード
          _InfoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  job.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 14),
                _InfoRow(
                  icon: Icons.location_on_outlined,
                  label: '勤務地',
                  value: job.place,
                ),
                if (job.date.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  _InfoRow(
                    icon: Icons.calendar_today_outlined,
                    label: '日付',
                    value: job.date,
                  ),
                ],
                if (job.startTime.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  _InfoRow(
                    icon: Icons.access_time_outlined,
                    label: '時間',
                    value: '${job.startTime} 〜 ${job.endTime}',
                  ),
                ],
                const SizedBox(height: 10),
                _InfoRow(
                  icon: Icons.attach_money,
                  label: '時給',
                  value: '¥${_formatNumber(job.pay)}',
                  valueColor: AppColors.payGreen,
                  valueBold: true,
                ),
                if (job.capacity > 0) ...[
                  const SizedBox(height: 10),
                  _InfoRow(
                    icon: Icons.group_outlined,
                    label: '募集人数',
                    value: '${job.capacity}名',
                  ),
                ],
                if (job.capacity > 0) ...[
                  const SizedBox(height: 14),
                  _CapacitySection(
                    applied: job.appliedCount,
                    capacity: job.capacity,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          // 応募状況カード
          _InfoCard(
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.people_outline,
                    color: AppColors.primary,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'みんなの応募数',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${job.appliedCount}人が応募中',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                if (isApplied)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      '応募済み ✓',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryDark,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // 仕事内容カード
          if (job.description.isNotEmpty) ...[
            _InfoCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '仕事内容',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    job.description,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textPrimary,
                      height: 1.7,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
          // タグカード
          if (job.tags.isNotEmpty) ...[
            _InfoCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'このバイトの特徴',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: job.tags.map((tag) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.primaryLight,
                          ),
                        ),
                        child: Text(
                          '# $tag',
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.primaryDark,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
          // 下部余白 (bottomNavBarの高さ分)
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  String _formatNumber(int n) {
    return n.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]},',
        );
  }
}

class _CapacitySection extends StatelessWidget {
  const _CapacitySection({required this.applied, required this.capacity});

  final int applied;
  final int capacity;

  @override
  Widget build(BuildContext context) {
    final ratio = (applied / capacity).clamp(0.0, 1.0);
    final remaining = (capacity - applied).clamp(0, capacity);

    Color barColor = AppColors.payGreen;
    if (ratio >= 0.9) {
      barColor = AppColors.error;
    } else if (ratio >= 0.6) {
      barColor = const Color(0xFFFF9F40);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              remaining > 0 ? '残り$remaining枠' : '満員',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: ratio >= 0.9 ? AppColors.error : AppColors.textPrimary,
              ),
            ),
            Text(
              '$applied / $capacity 名',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: ratio,
            backgroundColor: AppColors.divider,
            valueColor: AlwaysStoppedAnimation(barColor),
            minHeight: 6,
          ),
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: child,
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor = AppColors.textPrimary,
    this.valueBold = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color valueColor;
  final bool valueBold;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.textSecondary),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          value,
          style: TextStyle(
            fontSize: valueBold ? 16 : 14,
            color: valueColor,
            fontWeight:
                valueBold ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _ApplyBar extends StatelessWidget {
  const _ApplyBar({required this.jobId, required this.isApplied});

  final String jobId;
  final bool isApplied;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        16,
        12,
        16,
        12 + MediaQuery.of(context).padding.bottom,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.divider)),
      ),
      child: ApplyButton(jobId: jobId),
    );
  }
}
