import 'package:flutter_riverpod/flutter_riverpod.dart';

enum SortType {
  dateAsc,
  payDesc,
  popularityDesc,
}

extension SortTypeLabel on SortType {
  String get label {
    switch (this) {
      case SortType.dateAsc:
        return '日付が近い順';
      case SortType.payDesc:
        return '時給が高い順';
      case SortType.popularityDesc:
        return '人気順';
    }
  }
}

class FilterState {
  const FilterState({
    this.searchQuery = '',
    this.selectedPlace = '',
    this.selectedCategory = '',
    this.minPay = 0,
    this.sortType = SortType.dateAsc,
  });

  final String searchQuery;
  final String selectedPlace;
  final String selectedCategory;
  final int minPay;
  final SortType sortType;

  bool get isActive =>
      searchQuery.isNotEmpty ||
      selectedPlace.isNotEmpty ||
      selectedCategory.isNotEmpty ||
      minPay > 0;

  int get activeFilterCount {
    int count = 0;
    if (selectedPlace.isNotEmpty) count++;
    if (selectedCategory.isNotEmpty) count++;
    if (minPay > 0) count++;
    return count;
  }

  FilterState copyWith({
    String? searchQuery,
    String? selectedPlace,
    String? selectedCategory,
    int? minPay,
    SortType? sortType,
  }) {
    return FilterState(
      searchQuery: searchQuery ?? this.searchQuery,
      selectedPlace: selectedPlace ?? this.selectedPlace,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      minPay: minPay ?? this.minPay,
      sortType: sortType ?? this.sortType,
    );
  }
}

class FilterNotifier extends Notifier<FilterState> {
  @override
  FilterState build() => const FilterState();

  void setSearchQuery(String query) =>
      state = state.copyWith(searchQuery: query);

  void setPlace(String place) => state = state.copyWith(selectedPlace: place);

  void setCategory(String category) =>
      state = state.copyWith(selectedCategory: category);

  void setMinPay(int pay) => state = state.copyWith(minPay: pay);

  void setSortType(SortType sort) => state = state.copyWith(sortType: sort);

  // フィルタのみリセット（検索クエリと並び順は維持）
  void resetFilters() {
    state = FilterState(
      searchQuery: state.searchQuery,
      sortType: state.sortType,
    );
  }

  void reset() => state = const FilterState();
}

final filterProvider = NotifierProvider<FilterNotifier, FilterState>(
  FilterNotifier.new,
);
