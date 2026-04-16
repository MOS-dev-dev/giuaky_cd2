import 'package:flutter/material.dart';
import '../models/article.dart';
import '../services/api_service.dart';

class NewsProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<Article> _articles = [];
  List<Article> _filteredArticles = [];
  List<Article> _favoriteArticles = [];
  
  bool _isLoading = false;
  String _errorMessage = '';
  String _searchQuery = '';

  List<Article> get articles => _filteredArticles;
  List<Article> get favoriteArticles => _favoriteArticles;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;

  NewsProvider() {
    fetchNews();
  }

  Future<void> fetchNews() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _articles = await _apiService.fetchNews();
      _applySearch();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void searchNews(String query) {
    _searchQuery = query;
    _applySearch();
    notifyListeners();
  }

  void _applySearch() {
    if (_searchQuery.isEmpty) {
      _filteredArticles = _articles;
    } else {
      _filteredArticles = _articles
          .where((article) =>
              article.title.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }
  }

  void toggleFavorite(Article article) {
    final existingIndex =
        _favoriteArticles.indexWhere((item) => item.id == article.id);
    if (existingIndex >= 0) {
      _favoriteArticles.removeAt(existingIndex);
    } else {
      _favoriteArticles.add(article);
    }
    notifyListeners();
  }

  bool isFavorite(Article article) {
    return _favoriteArticles.any((item) => item.id == article.id);
  }
}
