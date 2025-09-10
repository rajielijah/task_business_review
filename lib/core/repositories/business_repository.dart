import '../../models/business.dart';
import '../../models/search_result.dart';

/// Abstract repository for business data operations
abstract class BusinessRepository {
  /// Search for businesses by query
  Future<SearchResult> searchBusinesses(String query, {int page = 1});

  /// Get business by ID
  Future<Business> getBusinessById(String id);

  /// Get nearby businesses
  Future<List<Business>> getNearbyBusinesses(double latitude, double longitude);

  /// Get popular businesses
  Future<List<Business>> getPopularBusinesses();

  /// Get businesses by category
  Future<List<Business>> getBusinessesByCategory(String category);

  /// Get all available categories
  Future<List<String>> getCategories();
}
