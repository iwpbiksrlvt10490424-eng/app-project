import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/applied_jobs_provider.dart';
import '../providers/saved_jobs_provider.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appliedCount = ref.watch(appliedJobIdsProvider).length;
    final savedCount = ref.watch(savedJobsProvider).length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        title: const Text('マイページ'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => _showSettings(context),
          ),
        ],
      ),
      body: ListView(
        children: [
          // プロフィールヘッダー
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
            child: Column(
              children: [
                Stack(
                  children: [
                    Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight.withValues(alpha: 0.25),
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text('👤', style: TextStyle(fontSize: 44)),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.edit,
                          color: Colors.white,
                          size: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Text(
                  'ゲストユーザー',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'ログインして全機能を使おう',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 22),
                // 統計
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Row(
                    children: [
                      _StatItem(
                        label: '応募済み',
                        value: '$appliedCount',
                        unit: '件',
                        icon: Icons.send_rounded,
                      ),
                      Container(
                        width: 1,
                        height: 40,
                        color: AppColors.divider,
                      ),
                      _StatItem(
                        label: 'お気に入り',
                        value: '$savedCount',
                        unit: '件',
                        icon: Icons.bookmark_rounded,
                      ),
                      Container(
                        width: 1,
                        height: 40,
                        color: AppColors.divider,
                      ),
                      const _StatItem(
                        label: '稼働実績',
                        value: '0',
                        unit: '回',
                        icon: Icons.work_rounded,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text('ログイン / 新規登録'),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // 活動履歴
          _SectionTitle(title: '活動履歴'),
          _MenuGroup(
            children: [
              _MenuItem(
                icon: Icons.send_rounded,
                iconColor: AppColors.primary,
                label: '応募履歴',
                trailing: '$appliedCount件',
                onTap: () => _showComingSoon(context),
              ),
              _MenuItem(
                icon: Icons.bookmark_rounded,
                iconColor: const Color(0xFF9B59B6),
                label: 'お気に入り求人',
                trailing: '$savedCount件',
                onTap: () => _showComingSoon(context),
              ),
              _MenuItem(
                icon: Icons.history_rounded,
                iconColor: const Color(0xFF3498DB),
                label: '閲覧履歴',
                onTap: () => _showComingSoon(context),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // 設定
          _SectionTitle(title: '設定'),
          _MenuGroup(
            children: [
              _MenuItem(
                icon: Icons.notifications_outlined,
                iconColor: const Color(0xFFFF9F40),
                label: '通知設定',
                onTap: () => _showComingSoon(context),
              ),
              _MenuItem(
                icon: Icons.person_outline_rounded,
                iconColor: AppColors.primary,
                label: 'プロフィール設定',
                onTap: () => _showComingSoon(context),
              ),
              _MenuItem(
                icon: Icons.location_on_outlined,
                iconColor: const Color(0xFF27AE60),
                label: '希望エリア設定',
                onTap: () => _showComingSoon(context),
              ),
              _MenuItem(
                icon: Icons.attach_money,
                iconColor: const Color(0xFF27AE60),
                label: '希望時給設定',
                onTap: () => _showComingSoon(context),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // サポート
          _SectionTitle(title: 'サポート'),
          _MenuGroup(
            children: [
              _MenuItem(
                icon: Icons.help_outline_rounded,
                iconColor: const Color(0xFF3498DB),
                label: 'よくある質問',
                onTap: () => _showComingSoon(context),
              ),
              _MenuItem(
                icon: Icons.mail_outline_rounded,
                iconColor: const Color(0xFF9B59B6),
                label: 'お問い合わせ',
                onTap: () => _showComingSoon(context),
              ),
              _MenuItem(
                icon: Icons.star_outline_rounded,
                iconColor: const Color(0xFFFF9F40),
                label: 'アプリを評価する',
                onTap: () => _showComingSoon(context),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // アプリ情報
          _SectionTitle(title: 'アプリ情報'),
          _MenuGroup(
            children: [
              _MenuItem(
                icon: Icons.shield_outlined,
                iconColor: AppColors.textSecondary,
                label: 'プライバシーポリシー',
                onTap: () => _showComingSoon(context),
              ),
              _MenuItem(
                icon: Icons.description_outlined,
                iconColor: AppColors.textSecondary,
                label: '利用規約',
                onTap: () => _showComingSoon(context),
              ),
              _MenuItem(
                icon: Icons.info_outline_rounded,
                iconColor: AppColors.textSecondary,
                label: 'バージョン情報',
                trailing: 'v1.0.0',
                onTap: null,
              ),
            ],
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('この機能は近日公開予定です'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.textPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showSettings(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('設定は近日公開予定です'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.textPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.label,
    required this.value,
    required this.unit,
    required this.icon,
  });

  final String label;
  final String value;
  final String unit;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(height: 6),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: value,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary,
                  ),
                ),
                TextSpan(
                  text: unit,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: AppColors.textSecondary,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _MenuGroup extends StatelessWidget {
  const _MenuGroup({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          for (int i = 0; i < children.length; i++) ...[
            children[i],
            if (i < children.length - 1)
              const Divider(
                height: 1,
                indent: 52,
                color: AppColors.divider,
              ),
          ],
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.icon,
    required this.iconColor,
    required this.label,
    this.trailing,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final String? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: iconColor.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(9),
        ),
        child: Icon(icon, color: iconColor, size: 18),
      ),
      title: Text(
        label,
        style: const TextStyle(
          fontSize: 15,
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailing != null)
            Text(
              trailing!,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          const SizedBox(width: 2),
          if (onTap != null)
            const Icon(
              Icons.chevron_right,
              color: AppColors.textLight,
              size: 20,
            ),
        ],
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
    );
  }
}
