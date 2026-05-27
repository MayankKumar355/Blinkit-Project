import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repository/searchRepositry.dart';
import '../authState/searchState.dart';

class SearchCubit extends Cubit<SearchState> {
  final SearchRepository repository;

  SearchCubit(this.repository) : super(SearchState()) {
    initSearch();

    startPlaceholderTimer([
      'Search " healthy diet"',
      'Search " ice-cream"',
      'Search " eyeshadow"',
      'Search " milk"',
      'Search "  fresh vegetables"',
      'Search "  diwali light"',
      'Search "  atta & dal"',

    ]);
  }

  Future<void> initSearch() async {
    emit(state.copyWith(isLoadingSuggestions: true, lastSearchedQuery: ''));
    try {
      final list = await repository.getSearchSuggestions();
      emit(state.copyWith(
        isLoadingSuggestions: false,
        suggestions: list,
        currentPlaceholder: list.isNotEmpty ? list[0] : "Search products...", lastSearchedQuery: '',
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoadingSuggestions: false,
        errorMessage: "Suggestions load nahi ho saki", lastSearchedQuery: '',
      ));
    }
  }

  Future<void> performSearch(String query) async {
    final trimmed = query.trim();
    if (trimmed.length < 2) {
      emit(state.copyWith(
        isSearching: false,
        errorMessage: trimmed.isEmpty ? null : "Kam se kam 2 characters enter karein", isLoadingSuggestions: false,
        lastSearchedQuery: '',
      ));
      return;
    }

    emit(state.copyWith(
      isSearching: true,
      errorMessage: null,
      lastSearchedQuery: trimmed, isLoadingSuggestions: false,
    ));

    try {
      final result = await repository.searchProducts(trimmed);

      if (result['success'] == false) {
        emit(state.copyWith(
          isSearching: false,
          errorMessage: result['message'] ?? "Kuch galat hua",
          isLoadingSuggestions: false, lastSearchedQuery: '',

        ));
      } else {
        emit(state.copyWith(
          isSearching: false,
          isLoadingSuggestions: false, lastSearchedQuery: '',
          // products: result['data'],
        ));
      }
    } catch (e) {
      emit(state.copyWith(
        isSearching: false,
        isLoadingSuggestions: false, lastSearchedQuery: '',
        errorMessage: "Search fail ho gaya",
      ));
    }
  }

  void clearSearch() {
    emit(state.copyWith(
      isSearching: false,
      errorMessage: null,
      isLoadingSuggestions: false,
      lastSearchedQuery: '',
    ));
  }

  // --- Naya function: Placeholder update karne ke liye ---
  void startPlaceholderTimer(List<String> hints) {
    if (hints.isEmpty) return;

    int index = 0;
    Timer.periodic(const Duration(seconds: 2), (timer) {
      if (isClosed) {
        timer.cancel();
        return;
      }

      index = (index + 1) % hints.length;
      emit(state.copyWith(
        currentPlaceholder: hints[index],
        isLoadingSuggestions: state.isLoadingSuggestions, // Purana state maintain karein
        isSearching: state.isSearching,
        lastSearchedQuery: state.lastSearchedQuery,
      ));
    });
  }}