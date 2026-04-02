import 'package:flutter/material.dart';
import '../models/service_model.dart';
import '../data/static_data.dart';

class ServiceProvider extends ChangeNotifier {
  List<ServiceModel> _services = [];
  List<ServiceModel> _filteredServices = [];
  List<ServiceModel> _trendingServices = [];
  String _searchQuery = '';
  String _selectedCategory = 'All';
  String _selectedPriceRange = 'All Prices';
  bool _isLoading = false;

  List<ServiceModel> get services => _filteredServices;
  List<ServiceModel> get trendingServices => _trendingServices;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  String get selectedPriceRange => _selectedPriceRange;
  bool get isLoading => _isLoading;
  List<String> get categories => StaticData.serviceCategories;
  List<String> get priceRanges => StaticData.priceRanges;

  Future<void> loadServices() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));

    _services = StaticData.services;
    _trendingServices = _services.where((s) => s.isTrending).toList();
    _applyFilters();

    _isLoading = false;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }

  void setPriceRange(String priceRange) {
    _selectedPriceRange = priceRange;
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    _filteredServices = _services.where((service) {
      bool matchesSearch = _searchQuery.isEmpty ||
          service.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          service.description.toLowerCase().contains(_searchQuery.toLowerCase());

      bool matchesCategory = _selectedCategory == 'All' ||
          service.category == _selectedCategory;

      bool matchesPrice = _matchesPriceRange(service.price);

      return matchesSearch && matchesCategory && matchesPrice;
    }).toList();
  }

  bool _matchesPriceRange(double price) {
    switch (_selectedPriceRange) {
      case 'Under \$20':
        return price < 20;
      case '\$20 - \$50':
        return price >= 20 && price <= 50;
      case '\$50 - \$100':
        return price > 50 && price <= 100;
      case 'Over \$100':
        return price > 100;
      default:
        return true;
    }
  }

  ServiceModel? getServiceById(String id) {
    try {
      return _services.firstWhere((s) => s.id == id);
    } catch (e) {
      return null;
    }
  }
}