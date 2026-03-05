import 'package:flutter/material.dart';
import '../models/job.dart';
import '../theme/app_theme.dart';
import 'apply_button.dart';

class JobCard extends StatelessWidget {
  const JobCard({
    super.key,
    required this.job,
    required this.onTap,
  });

  final Job job;
  final VoidCallback onTap;

  bool get _isPopular => job.appliedCount >= 20;
  bool get _isAlmostFull =>
      job.capacity > 0 && (job.capacity - job.appliedCount) <= 2;

  @override
  Widget build(BuildContext context) {
    final categoryColor = AppColors.getCategoryColor(job.category);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.divider),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 人気・残りわずかバッジ
                if (_isPopular || _isAlmostFull)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 10, 14, 0),
                    child: Row(
                      children: [
                        if (_isPopular)
                          _Badge(
                            label: '🔥 人気',
                            color: const Color(0xFFFF9F40),
                          ),
                        if (_isPopular && _isAlmostFull)
                          const SizedBox(width: 6),
                        if (_isAlmostFull)
                          _Badge(
                            label: '⚡ 残りわずか',
                            color: AppColors.error,
                          ),
                      ],
                    ),
                  ),
                // メイン情報行
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    14,
                    (_isPopular || _isAlmostFull) ? 10 : 14,
                    14,
                    0,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _EmojiIcon(emoji: job.emoji, color: categoryColor),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              job.title,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                                height: 1.3,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  size: 13,
                                  color: AppColors.textSecondary,
                                ),
                                const SizedBox(width: 2),
                                Text(
                                  job.place,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                if (job.date.isNotEmpty) ...[
                                  const Text(
                                    '  ·  ',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: AppColors.textLight,
                                    ),
                                  ),
                                  Flexible(
                                    child: Text(
                                      '${job.date} ${job.startTime}〜${job.endTime}',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: AppColors.textSecondary,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      ApplyButton(jobId: job.id, compact: true),
                    ],
                  ),
                ),
                // 時給・応募数
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 10, 14, 0),
                  child: Row(
                    children: [
                      Text(
                        '¥${_formatNumber(job.pay)}/時',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: AppColors.payGreen,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Icon(
                        Icons.people_outline,
                        size: 14,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        '${job.appliedCount}人が応募',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      if (job.capacity > 0) ...[
                        const SizedBox(width: 6),
                        Text(
                          '/ ${job.capacity}名募集',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textLight,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                // 残枠プログレスバー
                if (job.capacity > 0)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 6, 14, 0),
                    child: _CapacityBar(
                      applied: job.appliedCount,
                      capacity: job.capacity,
                    ),
                  ),
                // タグ
                if (job.tags.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 8, 14, 0),
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: job.tags.take(4).map((tag) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: AppColors.divider),
                          ),
                          child: Text(
                            tag,
                            style: const TextStyle(
                              fontSize: 11,
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                const SizedBox(height: 14),
              ],
            ),
          ),
        ),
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

class _Badge extends StatelessWidget {
  const _Badge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

class _CapacityBar extends StatelessWidget {
  const _CapacityBar({required this.applied, required this.capacity});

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
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: ratio,
            backgroundColor: AppColors.divider,
            valueColor: AlwaysStoppedAnimation(barColor),
            minHeight: 4,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          remaining > 0 ? '残り$remaining枠' : '満員',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: ratio >= 0.9 ? AppColors.error : AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _EmojiIcon extends StatelessWidget {
  const _EmojiIcon({required this.emoji, required this.color});

  final String emoji;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(emoji, style: const TextStyle(fontSize: 24)),
      ),
    );
  }
}
