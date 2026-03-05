import 'package:flutter_riverpod/flutter_riverpod.dart';

class FilterState {
  const FilterState({
    this.searchQuery = '',
    this.selectedPlace = '',
    this.minPay = 0,
  });

  final String searchQuery;
  final String selectedPlace;
  final int minPay;

  bool get isActive =>
      searchQuery.isNotEmpty || selectedPlace.isNotEmpty || minPay > 0;

  FilterState copyWith({
    String? searchQuery,
    String? selectedPlace,
    int? minPay,
  }) {
    return FilterState(
      searchQuery: searchQuery ?? this.searchQuery,
      selectedPlace: selectedPlace ?? this.selectedPlace,
      minPay: minPay ?? this.minPay,
    );
  }
}

class FilterNotifier extends Notifier<FilterState> {
  @override
  FilterState build() => const FilterState();

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void setPlace(String place) {
    state = state.copyWith(selectedPlace: place);
  }

  void setMinPay(int pay) {
    state = state.copyWith(minPay: pay);
  }

  void reset() {
    state = const FilterState();
  }
}

final filterProvider = NotifierProvider<FilterNotifier, FilterState>(
  FilterNotifier.new,
);
