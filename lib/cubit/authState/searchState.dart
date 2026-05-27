class SearchState {
  final List<String> suggestions;
  final String currentPlaceholder;
  final bool isSearching;
  final String errorMessage;
  // In dono ko add karna zaroori hai
  final bool isLoadingSuggestions;
  final String lastSearchedQuery;

  SearchState({
    this.suggestions = const [],
    this.currentPlaceholder = "Search items",
    this.isSearching = false,
    this.errorMessage = "",
    this.isLoadingSuggestions = false,
    this.lastSearchedQuery = "",
  });

  SearchState copyWith({
    List<String>? suggestions,
    String? currentPlaceholder,
    bool? isSearching,
    String? errorMessage,
    bool? isLoadingSuggestions, // Inhe optional (?) banayein
    String? lastSearchedQuery,   // Inhe optional (?) banayein
  }) {
    return SearchState(
      suggestions: suggestions ?? this.suggestions,
      currentPlaceholder: currentPlaceholder ?? this.currentPlaceholder,
      isSearching: isSearching ?? this.isSearching,
      errorMessage: errorMessage ?? this.errorMessage,
      isLoadingSuggestions: isLoadingSuggestions ?? this.isLoadingSuggestions,
      lastSearchedQuery: lastSearchedQuery ?? this.lastSearchedQuery,
    );
  }
}