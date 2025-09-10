import 'business.dart';

class SearchResult {
  final List<Business> businesses;
  final int totalCount;
  final int currentPage;
  final int totalPages;
  final String query;
  final bool hasMore;

  const SearchResult({
    required this.businesses,
    required this.totalCount,
    required this.currentPage,
    required this.totalPages,
    required this.query,
    required this.hasMore,
  });

  factory SearchResult.fromJson(Map<String, dynamic> json) {
    return SearchResult(
      businesses: (json['businesses'] as List<dynamic>?)
              ?.map((business) => Business.fromJson(business))
              .toList() ??
          [],
      totalCount: json['totalCount'] ?? 0,
      currentPage: json['currentPage'] ?? 1,
      totalPages: json['totalPages'] ?? 1,
      query: json['query'] ?? '',
      hasMore: json['hasMore'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'businesses': businesses.map((business) => business.toJson()).toList(),
      'totalCount': totalCount,
      'currentPage': currentPage,
      'totalPages': totalPages,
      'query': query,
      'hasMore': hasMore,
    };
  }

  SearchResult copyWith({
    List<Business>? businesses,
    int? totalCount,
    int? currentPage,
    int? totalPages,
    String? query,
    bool? hasMore,
  }) {
    return SearchResult(
      businesses: businesses ?? this.businesses,
      totalCount: totalCount ?? this.totalCount,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      query: query ?? this.query,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}
