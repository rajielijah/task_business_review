import '../models/business.dart';
import '../models/search_result.dart';
import '../core/repositories/business_repository.dart';
import '../core/providers/base_provider.dart';
import '../core/constants/app_constants.dart';

class BusinessProvider extends BaseProvider {
  final BusinessRepository _businessRepository;

  List<Business> _businesses = [];
  Business? _selectedBusiness;
  SearchResult? _lastSearchResult;
  String _lastQuery = '';

  BusinessProvider(this._businessRepository);

  List<Business> get businesses => _businesses;
  Business? get selectedBusiness => _selectedBusiness;
  SearchResult? get lastSearchResult => _lastSearchResult;
  String get lastQuery => _lastQuery;

  Future<void> searchBusinesses(String query, {int page = 1}) async {
    if (query.trim().length < AppConstants.minSearchLength) {
      setError(
          'Search query must be at least ${AppConstants.minSearchLength} characters');
      return;
    }

    _lastQuery = query.trim();

    await executeWithLoading(() async {
      final searchResult =
          await _businessRepository.searchBusinesses(query, page: page);

      if (page == 1) {
        _businesses = searchResult.businesses;
      } else {
        _businesses.addAll(searchResult.businesses);
      }

      _lastSearchResult = searchResult;
      notifyListeners();
    });
  }

  Future<void> loadMoreBusinesses() async {
    if (_lastSearchResult == null || !_lastSearchResult!.hasMore || isLoading) {
      return;
    }

    await searchBusinesses(_lastQuery,
        page: _lastSearchResult!.currentPage + 1);
  }

  Future<void> getBusinessById(String id) async {
    await executeWithLoading(() async {
      _selectedBusiness = await _businessRepository.getBusinessById(id);
      notifyListeners();
    });
  }

  Future<void> getNearbyBusinesses(double latitude, double longitude) async {
    await executeWithLoading(() async {
      _businesses =
          await _businessRepository.getNearbyBusinesses(latitude, longitude);
      notifyListeners();
    });
  }

  Future<void> getPopularBusinesses() async {
    await executeWithLoading(() async {
      _businesses = await _businessRepository.getPopularBusinesses();
      notifyListeners();
    });
  }

  void clearSearch() {
    _businesses = [];
    _lastSearchResult = null;
    _lastQuery = '';
    clearMessages();
    notifyListeners();
  }

  void setSelectedBusiness(Business? business) {
    _selectedBusiness = business;
    notifyListeners();
  }
}
