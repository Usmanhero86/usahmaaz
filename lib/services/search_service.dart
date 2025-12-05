import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'logging_service.dart';

/// Generic search controller for implementing search functionality
class SearchController<T> extends GetxController {
  // Observable state
  final RxList<T> searchResults = <T>[].obs;
  final RxList<T> allItems = <T>[].obs;
  final RxBool isSearching = false.obs;
  final RxString searchQuery = ''.obs;
  final RxString error = ''.obs;
  
  // Search configuration
  final Future<List<T>> Function(String query)? searchFunction;
  final bool Function(T item, String query)? localSearchFunction;
  
  SearchController({
    this.searchFunction,
    this.localSearchFunction,
  });

  /// Set all items for local search
  void setItems(List<T> items) {
    allItems.value = items;
    searchResults.value = items;
  }

  /// Perform search
  Future<void> search(String query) async {
    searchQuery.value = query.trim();
    
    // Clear results if query is empty
    if (searchQuery.value.isEmpty) {
      searchResults.value = allItems;
      return;
    }
    
    try {
      isSearching.value = true;
      error.value = '';
      
      LoggingService.debug('Searching for: ${searchQuery.value}');
      
      // Use API search if available
      if (searchFunction != null) {
        final results = await searchFunction!(searchQuery.value);
        searchResults.value = results;
        LoggingService.info('Search returned ${results.length} results');
      }
      // Otherwise use local search
      else if (localSearchFunction != null) {
        final results = allItems.where((item) {
          return localSearchFunction!(item, searchQuery.value);
        }).toList();
        searchResults.value = results;
        LoggingService.info('Local search returned ${results.length} results');
      }
    } catch (e, stackTrace) {
      error.value = e.toString();
      LoggingService.error('Search failed', e, stackTrace);
    } finally {
      isSearching.value = false;
    }
  }

  /// Clear search
  void clearSearch() {
    searchQuery.value = '';
    searchResults.value = allItems;
    error.value = '';
  }

  /// Debounced search (useful for search-as-you-type)
  void searchDebounced(String query, {Duration delay = const Duration(milliseconds: 500)}) {
    // Cancel previous timer if exists
    Future.delayed(delay, () {
      if (searchQuery.value == query.trim()) {
        search(query);
      }
    });
  }
}

/// Search helper utilities
class SearchHelper {
  /// Fuzzy search - checks if query matches item with some tolerance
  static bool fuzzyMatch(String text, String query) {
    final lowerText = text.toLowerCase();
    final lowerQuery = query.toLowerCase();
    
    // Exact match
    if (lowerText.contains(lowerQuery)) return true;
    
    // Check if all query characters appear in order
    int textIndex = 0;
    for (int i = 0; i < lowerQuery.length; i++) {
      textIndex = lowerText.indexOf(lowerQuery[i], textIndex);
      if (textIndex == -1) return false;
      textIndex++;
    }
    
    return true;
  }

  /// Highlight matching text in search results
  static List<TextSpan> highlightMatches(
    String text,
    String query,
    TextStyle normalStyle,
    TextStyle highlightStyle,
  ) {
    if (query.isEmpty) {
      return [TextSpan(text: text, style: normalStyle)];
    }

    final spans = <TextSpan>[];
    final lowerText = text.toLowerCase();
    final lowerQuery = query.toLowerCase();
    
    int lastIndex = 0;
    int index = lowerText.indexOf(lowerQuery);
    
    while (index != -1) {
      // Add text before match
      if (index > lastIndex) {
        spans.add(TextSpan(
          text: text.substring(lastIndex, index),
          style: normalStyle,
        ));
      }
      
      // Add matched text
      spans.add(TextSpan(
        text: text.substring(index, index + query.length),
        style: highlightStyle,
      ));
      
      lastIndex = index + query.length;
      index = lowerText.indexOf(lowerQuery, lastIndex);
    }
    
    // Add remaining text
    if (lastIndex < text.length) {
      spans.add(TextSpan(
        text: text.substring(lastIndex),
        style: normalStyle,
      ));
    }
    
    return spans;
  }

  /// Calculate search relevance score
  static double calculateRelevance(String text, String query) {
    final lowerText = text.toLowerCase();
    final lowerQuery = query.toLowerCase();
    
    // Exact match gets highest score
    if (lowerText == lowerQuery) return 1.0;
    
    // Starts with query gets high score
    if (lowerText.startsWith(lowerQuery)) return 0.9;
    
    // Contains query gets medium score
    if (lowerText.contains(lowerQuery)) return 0.7;
    
    // Fuzzy match gets lower score
    if (fuzzyMatch(text, query)) return 0.5;
    
    return 0.0;
  }
}

