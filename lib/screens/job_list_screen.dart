import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/filtered_jobs_provider.dart';
import '../providers/filter_provider.dart';
import '../providers/categories_provider.dart';
import '../providers/jobs_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/job_card.dart';
import '../widgets/filter_bottom_sheet.dart';
import 'job_detail_screen.dart';

class JobListScreen extends ConsumerStatefulWidget {
  const JobListScreen({super.key});

  @override
  ConsumerState<JobListScreen> createState() => _JobListScreenState();
}

class _JobListScreenState extends ConsumerState<JobListScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const FilterBottomSheet(),
    );
  }

  void _navigateToDetail(String jobId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => JobDetailScreen(jobId: jobId),
      ),
    );
  }

  Future<void> _refresh() async {
    ref.invalidate(jobsProvider);
    await ref.read(jobsProvider.future);
  }

  @override
  Widget build(BuildContext context) {
    final filteredAsync = ref.watch(filteredJobsProvider);
    final filter = ref.watch(filterProvider);
    final hasActiveFilter = filter.activeFilterCount > 0;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'SUKIE',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 26,
            fontWeight: FontWeight.w900,
            letterSpacing: -1,
          ),
        ),
        actions: [
          PopupMenuButton<SortType>(
            icon: const Icon(Icons.sort_rounded),
            tooltip: '並び替え',
            onSelected: (sort) {
              ref.read(filterProvider.notifier).setSortType(sort);
            },
            itemBuilder: (_) => SortType.values
                .map(
                  (s) => PopupMenuItem(
                    value: s,
                    child: Row(
                      children: [
                        Icon(
                          filter.sortType == s
                              ? Icons.radio_button_checked
                              : Icons.radio_button_unchecked,
                          size: 18,
                          color: filter.sortType == s
                              ? AppColors.primary
                              : AppColors.textLight,
                        ),
                        const SizedBox(width: 8),
                        Text(s.label),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
          Badge(
            isLabelVisible: hasActiveFilter,
            backgroundColor: AppColors.primary,
            child: IconButton(
              icon: const Icon(Icons.tune_rounded),
              tooltip: '絞り込み',
              onPressed: _showFilterSheet,
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: Column(
        children: [
          _SearchBar(
            controller: _searchController,
            query: filter.searchQuery,
            onChanged: (v) =>
                ref.read(filterProvider.notifier).setSearchQuery(v),
            onClear: () {
              _searchController.clear();
              ref.read(filterProvider.notifier).setSearchQuery('');
            },
          ),
          _CategoryChipsRow(
            selectedCategory: filter.selectedCategory,
            onCategorySelected: (cat) =>
                ref.read(filterProvider.notifier).setCategory(cat),
          ),
          if (hasActiveFilter) _ActiveFilterRow(filter: filter),
          Expanded(
            child: filteredAsync.when(
              loading: () => const _LoadingView(),
              error: (e, _) => _ErrorView(
                onRetry: () => ref.invalidate(jobsProvider),
              ),
              data: (jobs) {
                if (jobs.isEmpty) {
                  return _EmptyView(
                    hasFilter: filter.isActive,
                    onReset: () {
                      _searchController.clear();
                      ref.read(filterProvider.notifier).reset();
                    },
                  );
                }
                return RefreshIndicator(
                  color: AppColors.primary,
                  onRefresh: _refresh,
                  child: CustomScrollView(
                    slivers: [
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                        sliver: SliverToBoxAdapter(
                          child: Text(
                            '${jobs.length}件の仕事',
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
                        sliver: SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (_, i) => JobCard(
                              job: jobs[i],
                              onTap: () => _navigateToDetail(jobs[i].id),
                            ),
                            childCount: jobs.length,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ─── カテゴリチップ行 ─────────────────────────────────────────────

class _CategoryChipsRow extends ConsumerWidget {
  const _CategoryChipsRow({
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider);
    if (categories.isEmpty) return const SizedBox.shrink();

    return Container(
      color: Colors.white,
      height: 46,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final isAll = i == 0;
          final category = isAll ? '' : categories[i - 1];
          final label = isAll ? 'すべて' : category;
          final isSelected =
              isAll ? selectedCategory.isEmpty : selectedCategory == category;
          final color = isAll
              ? AppColors.primary
              : AppColors.getCategoryColor(category);

          return Center(
            child: GestureDetector(
              onTap: () => onCategorySelected(isAll ? '' : category),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: isSelected ? color : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? color : AppColors.divider,
                  ),
                ),
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color:
                        isSelected ? Colors.white : AppColors.textSecondary,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ─── 検索バー ─────────────────────────────────────────────────────

class _SearchBar extends StatelessWidget {
  const _SearchBar({
    required this.controller,
    required this.query,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final String query;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: 'キーワード検索（池袋、カフェ、接客...）',
          prefixIcon: const Icon(
            Icons.search,
            color: AppColors.textSecondary,
            size: 20,
          ),
          suffixIcon: query.isNotEmpty
              ? IconButton(
                  icon: const Icon(
                    Icons.cancel,
                    size: 18,
                    color: AppColors.textSecondary,
                  ),
                  onPressed: onClear,
                )
              : null,
        ),
      ),
    );
  }
}

// ─── アクティブフィルタ行 ─────────────────────────────────────────

class _ActiveFilterRow extends StatelessWidget {
  const _ActiveFilterRow({required this.filter});

  final FilterState filter;

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, _) {
        return Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
          child: Wrap(
            spacing: 6,
            children: [
              if (filter.selectedCategory.isNotEmpty)
                _FilterChipBadge(
                  label: filter.selectedCategory,
                  onRemove: () =>
                      ref.read(filterProvider.notifier).setCategory(''),
                ),
              if (filter.selectedPlace.isNotEmpty)
                _FilterChipBadge(
                  label: '📍 ${filter.selectedPlace}',
                  onRemove: () =>
                      ref.read(filterProvider.notifier).setPlace(''),
                ),
              if (filter.minPay > 0)
                _FilterChipBadge(
                  label: '¥${filter.minPay}以上',
                  onRemove: () =>
                      ref.read(filterProvider.notifier).setMinPay(0),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _FilterChipBadge extends StatelessWidget {
  const _FilterChipBadge({required this.label, required this.onRemove});

  final String label;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 4, 4, 4),
      decoration: BoxDecoration(
        color: AppColors.primaryLight.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primaryLight),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 2),
          GestureDetector(
            onTap: onRemove,
            child: const Icon(
              Icons.close,
              size: 14,
              color: AppColors.primaryDark,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Loading / Error / Empty ──────────────────────────────────────

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      itemCount: 6,
      itemBuilder: (_, __) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: _SkeletonCard(),
      ),
    );
  }
}

class _SkeletonCard extends StatefulWidget {
  @override
  State<_SkeletonCard> createState() => _SkeletonCardState();
}

class _SkeletonCardState extends State<_SkeletonCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.4, end: 0.9).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (_, __) {
        return Opacity(
          opacity: _animation.value,
          child: Container(
            height: 130,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.divider),
            ),
          ),
        );
      },
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('😥', style: TextStyle(fontSize: 48)),
            const SizedBox(height: 16),
            const Text(
              'データを読み込めませんでした',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'ネットワーク接続を確認してください',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: onRetry,
              child: const Text('再読み込み'),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  const _EmptyView({required this.hasFilter, required this.onReset});

  final bool hasFilter;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🔍', style: TextStyle(fontSize: 48)),
            const SizedBox(height: 16),
            const Text(
              '該当する仕事が見つかりません',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'キーワードや絞り込み条件を\n変えてみてください',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
                height: 1.6,
              ),
            ),
            if (hasFilter) ...[
              const SizedBox(height: 24),
              OutlinedButton(
                onPressed: onReset,
                child: const Text('条件をリセット'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
