import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../data/static_data.dart';

class ProductProvider with ChangeNotifier {
  List<ProductModel> _products = [];
  List<ProductModel> _filteredProducts = [];
  String _selectedCategory = 'All';
  String _searchQuery = '';
  List<String> _savedItems = [];

  List<ProductModel> get products => _filteredProducts;
  List<ProductModel> get allProducts => _products;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  List<String> get savedItems => _savedItems;

  List<ProductModel> get trendingProducts =>
      _products.where((p) => p.isTrending).toList();

  List<ProductModel> get featuredProducts =>
      _products.where((p) => p.isFeatured).toList();

  List<String> get categories => StaticData.categories;

  ProductProvider() {
    loadProducts();
  }

  void loadProducts() {
    _products = StaticData.products;
    _filteredProducts = List.from(_products);
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    _filterProducts();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _filterProducts();
  }

  void _filterProducts() {
    _filteredProducts = _products.where((product) {
      final matchesCategory =
          _selectedCategory == 'All' || product.category == _selectedCategory;
      final matchesSearch = _searchQuery.isEmpty ||
          product.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          product.description.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
    notifyListeners();
  }

  ProductModel? getProductById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  void toggleSavedItem(String productId) {
    if (_savedItems.contains(productId)) {
      _savedItems.remove(productId);
    } else {
      _savedItems.add(productId);
    }
    notifyListeners();
  }

  bool isItemSaved(String productId) => _savedItems.contains(productId);

  List<ProductModel> getSavedProducts() {
    return _products.where((p) => _savedItems.contains(p.id)).toList();
  }
}