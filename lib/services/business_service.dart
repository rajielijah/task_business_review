import '../models/business.dart';
import '../models/search_result.dart';

class BusinessService {
  static final List<Business> _mockBusinesses = [
    const Business(
      id: '1',
      name: 'The Coffee Bean',
      address: '123 Main St, New York, NY 10001',
      phone: '+1 (555) 123-4567',
      website: 'https://coffeebean.com',
      rating: 4.5,
      reviewCount: 128,
      imageUrl:
          'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=400',
      categories: ['Coffee', 'Cafe', 'Breakfast'],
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
      categories: ['Pizza', 'Italian', 'Dinner'],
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
      categories: ['Sushi', 'Japanese', 'Lunch'],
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
      categories: ['Burgers', 'American', 'Fast Food'],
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
      categories: ['Mexican', 'Tacos', 'Lunch'],
      latitude: 40.7614,
      longitude: -73.9776,
      googlePlaceId: 'ChIJd8BlQ2BZwokRAFQEcDlJRAI',
    ),
  ];

  Future<SearchResult> searchBusinesses(String query,
      {int page = 1, int limit = 10}) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));

      final filteredBusinesses = _mockBusinesses
          .where((business) =>
              business.name.toLowerCase().contains(query.toLowerCase()) ||
              business.categories.any((category) =>
                  category.toLowerCase().contains(query.toLowerCase())) ||
              business.address.toLowerCase().contains(query.toLowerCase()))
          .toList();

      final startIndex = (page - 1) * limit;
      final endIndex = (startIndex + limit).clamp(0, filteredBusinesses.length);
      final paginatedBusinesses = filteredBusinesses.sublist(
        startIndex,
        endIndex,
      );

      return SearchResult(
        businesses: paginatedBusinesses,
        totalCount: filteredBusinesses.length,
        currentPage: page,
        totalPages: (filteredBusinesses.length / limit).ceil(),
        query: query,
        hasMore: endIndex < filteredBusinesses.length,
      );
    } catch (e) {
      throw Exception('Failed to search businesses: $e');
    }
  }

  Future<Business?> getBusinessById(String id) async {
    try {
      await Future.delayed(const Duration(milliseconds: 300));

      return _mockBusinesses.firstWhere(
        (business) => business.id == id,
        orElse: () => throw Exception('Business not found'),
      );
    } catch (e) {
      return null;
    }
  }

  Future<List<Business>> getNearbyBusinesses(double latitude, double longitude,
      {int radius = 1000}) async {
    try {
      await Future.delayed(const Duration(milliseconds: 400));

      return _mockBusinesses;
    } catch (e) {
      throw Exception('Failed to get nearby businesses: $e');
    }
  }

  Future<List<Business>> getPopularBusinesses({int limit = 10}) async {
    try {
      await Future.delayed(const Duration(milliseconds: 300));

      final sortedBusinesses = List<Business>.from(_mockBusinesses);
      sortedBusinesses.sort((a, b) {
        final aScore = a.rating * a.reviewCount;
        final bScore = b.rating * b.reviewCount;
        return bScore.compareTo(aScore);
      });

      return sortedBusinesses.take(limit).toList();
    } catch (e) {
      throw Exception('Failed to get popular businesses: $e');
    }
  }
}
