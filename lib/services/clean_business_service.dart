import '../models/business.dart';
import '../models/search_result.dart';
import '../config/app_config.dart';

class CleanBusinessService {
  static final List<Business> _businesses = [
    const Business(
      id: '1',
      name: 'The Coffee Bean & Tea Leaf',
      address: '123 Main St, New York, NY 10001',
      phone: '+1 (555) 123-4567',
      website: 'https://coffeebean.com',
      rating: 4.5,
      reviewCount: 128,
      imageUrl:
          'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=400',
      categories: ['Coffee', 'Cafe', 'Breakfast', 'Tea'],
      latitude: 40.7128,
      longitude: -74.0060,
      googlePlaceId: 'ChIJd8BlQ2BZwokRAFQEcDlJRAI',
    ),
    const Business(
      id: '2',
      name: 'Pizza Palace',
      address: '456 Oak Ave, New York, NY 10002',
      phone: '+1 (555) 234-5678',
      website: 'https://pizzapalace.com',
      rating: 4.2,
      reviewCount: 89,
      imageUrl:
          'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=400',
      categories: ['Pizza', 'Italian', 'Dinner', 'Family'],
      latitude: 40.7589,
      longitude: -73.9851,
      googlePlaceId: 'ChIJd8BlQ2BZwokRAFQEcDlJRAI',
    ),
    const Business(
      id: '3',
      name: 'Sushi Zen',
      address: '789 Pine St, New York, NY 10003',
      phone: '+1 (555) 345-6789',
      website: 'https://sushizen.com',
      rating: 4.8,
      reviewCount: 156,
      imageUrl:
          'https://images.unsplash.com/photo-1579584425555-c3ce17fd1871?w=400',
      categories: ['Sushi', 'Japanese', 'Lunch', 'Fine Dining'],
      latitude: 40.7505,
      longitude: -73.9934,
      googlePlaceId: 'ChIJd8BlQ2BZwokRAFQEcDlJRAI',
    ),
    const Business(
      id: '4',
      name: 'Burger Joint',
      address: '321 Elm St, New York, NY 10004',
      phone: '+1 (555) 456-7890',
      website: 'https://burgerjoint.com',
      rating: 4.0,
      reviewCount: 67,
      imageUrl:
          'https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=400',
      categories: ['Burgers', 'American', 'Fast Food', 'Casual'],
      latitude: 40.7282,
      longitude: -74.0776,
      googlePlaceId: 'ChIJd8BlQ2BZwokRAFQEcDlJRAI',
    ),
    const Business(
      id: '5',
      name: 'Taco Fiesta',
      address: '654 Maple Ave, New York, NY 10005',
      phone: '+1 (555) 567-8901',
      website: 'https://tacofiesta.com',
      rating: 4.3,
      reviewCount: 94,
      imageUrl:
          'https://images.unsplash.com/photo-1565299624946-b28f40a0ca4b?w=400',
      categories: ['Mexican', 'Tacos', 'Lunch', 'Spicy'],
      latitude: 40.7614,
      longitude: -73.9776,
      googlePlaceId: 'ChIJd8BlQ2BZwokRAFQEcDlJRAI',
    ),
    const Business(
      id: '6',
      name: 'Green Garden',
      address: '987 Broadway, New York, NY 10006',
      phone: '+1 (555) 678-9012',
      website: 'https://greengarden.com',
      rating: 4.6,
      reviewCount: 203,
      imageUrl:
          'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=400',
      categories: ['Vegetarian', 'Healthy', 'Salads', 'Organic'],
      latitude: 40.7614,
      longitude: -73.9776,
      googlePlaceId: 'ChIJd8BlQ2BZwokRAFQEcDlJRAI',
    ),
    const Business(
      id: '7',
      name: 'Steakhouse Prime',
      address: '147 5th Ave, New York, NY 10007',
      phone: '+1 (555) 789-0123',
      website: 'https://steakhouseprime.com',
      rating: 4.7,
      reviewCount: 178,
      imageUrl:
          'https://images.unsplash.com/photo-1546833999-b9f581a1996d?w=400',
      categories: ['Steak', 'Fine Dining', 'Dinner', 'Wine'],
      latitude: 40.7505,
      longitude: -73.9934,
      googlePlaceId: 'ChIJd8BlQ2BZwokRAFQEcDlJRAI',
    ),
    const Business(
      id: '8',
      name: 'Noodle House',
      address: '258 Canal St, New York, NY 10008',
      phone: '+1 (555) 890-1234',
      website: 'https://noodlehouse.com',
      rating: 4.1,
      reviewCount: 92,
      imageUrl:
          'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=400',
      categories: ['Asian', 'Noodles', 'Soup', 'Lunch'],
      latitude: 40.7282,
      longitude: -74.0776,
      googlePlaceId: 'ChIJd8BlQ2BZwokRAFQEcDlJRAI',
    ),
  ];

  Future<SearchResult> searchBusinesses(
    String query, {
    int page = 1,
    int limit = 10,
  }) async {
    try {
      await Future.delayed(
          const Duration(milliseconds: AppConfig.mockDataDelayMs));

      if (query.trim().length < AppConfig.minSearchLength) {
        return const SearchResult(
          businesses: [],
          totalCount: 0,
          currentPage: 1,
          totalPages: 0,
          query: '',
          hasMore: false,
        );
      }

      final filteredBusinesses = _filterBusinesses(query);

      final paginatedBusinesses = _paginateResults(
        filteredBusinesses,
        page,
        limit,
      );

      return SearchResult(
        businesses: paginatedBusinesses,
        totalCount: filteredBusinesses.length,
        currentPage: page,
        totalPages: (filteredBusinesses.length / limit).ceil(),
        query: query,
        hasMore: (page * limit) < filteredBusinesses.length,
      );
    } catch (e) {
      throw BusinessServiceException('Failed to search businesses');
    }
  }

  Future<Business?> getBusinessById(String id) async {
    try {
      await Future.delayed(
          const Duration(milliseconds: AppConfig.mockDataDelayMs));

      return _businesses.firstWhere(
        (business) => business.id == id,
        orElse: () =>
            throw BusinessNotFoundException('Business with ID $id not found'),
      );
    } on BusinessNotFoundException {
      return null;
    } catch (e) {
      throw BusinessServiceException('Failed to get business');
    }
  }

  Future<List<Business>> getNearbyBusinesses(
    double latitude,
    double longitude, {
    int radius = 1000,
  }) async {
    try {
      await Future.delayed(
          const Duration(milliseconds: AppConfig.mockDataDelayMs));

      return List.from(_businesses);
    } catch (e) {
      throw BusinessServiceException('Failed to get nearby businesses');
    }
  }

  Future<List<Business>> getPopularBusinesses({int limit = 10}) async {
    try {
      await Future.delayed(
          const Duration(milliseconds: AppConfig.mockDataDelayMs));

      final sortedBusinesses = List<Business>.from(_businesses);
      sortedBusinesses.sort(_compareBusinessesByPopularity);

      return sortedBusinesses.take(limit).toList();
    } catch (e) {
      throw BusinessServiceException('Failed to get popular businesses');
    }
  }

  List<String> getAllCategories() {
    final categories = <String>{};
    for (final business in _businesses) {
      categories.addAll(business.categories);
    }
    return categories.toList()..sort();
  }

  Future<List<String>> getCategories() async {
    try {
      await Future.delayed(
          const Duration(milliseconds: AppConfig.mockDataDelayMs));
      return getAllCategories();
    } catch (e) {
      throw BusinessServiceException('Failed to get categories');
    }
  }

  Future<List<Business>> getBusinessesByCategory(String category) async {
    try {
      await Future.delayed(
          const Duration(milliseconds: AppConfig.mockDataDelayMs));

      return _businesses
          .where((business) => business.categories
              .any((cat) => cat.toLowerCase().contains(category.toLowerCase())))
          .toList();
    } catch (e) {
      throw BusinessServiceException('Failed to get businesses by category');
    }
  }

  List<Business> _filterBusinesses(String query) {
    final lowercaseQuery = query.toLowerCase();

    return _businesses.where((business) {
      return business.name.toLowerCase().contains(lowercaseQuery) ||
          business.categories.any(
              (category) => category.toLowerCase().contains(lowercaseQuery)) ||
          business.address.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }

  List<Business> _paginateResults(
    List<Business> businesses,
    int page,
    int limit,
  ) {
    final startIndex = (page - 1) * limit;
    final endIndex = (startIndex + limit).clamp(0, businesses.length);

    if (startIndex >= businesses.length) {
      return [];
    }

    return businesses.sublist(startIndex, endIndex);
  }

  int _compareBusinessesByPopularity(Business a, Business b) {
    final scoreA = a.rating * a.reviewCount;
    final scoreB = b.rating * b.reviewCount;

    return scoreB.compareTo(scoreA);
  }
}

class BusinessServiceException implements Exception {
  final String message;
  BusinessServiceException(this.message);

  @override
  String toString() => 'BusinessServiceException: $message';
}

class BusinessNotFoundException implements Exception {
  final String message;
  BusinessNotFoundException(this.message);

  @override
  String toString() => 'BusinessNotFoundException: $message';
}
