import 'package:flutter/material.dart';
import '../models/news_item.dart';
import '../services/api_service.dart';
import '../services/hive_service.dart';

class NewsProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<NewsItem> _articles = [];
  List<NewsItem> _blogs = [];
  List<NewsItem> _reports = [];
  List<NewsItem> _favorites = [];
  
  bool _isLoading = false;
  String? _error;
  String _currentCategory = 'articles';

  List<NewsItem> get articles => _articles;
  List<NewsItem> get blogs => _blogs;
  List<NewsItem> get reports => _reports;
  List<NewsItem> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get currentCategory => _currentCategory;

  List<NewsItem> get currentNews {
    switch (_currentCategory) {
      case 'articles':
        return _articles;
      case 'blogs':
        return _blogs;
      case 'reports':
        return _reports;
      default:
        return _articles;
    }
  }

  void setCategory(String category) {
    _currentCategory = category;
    notifyListeners();
  }

  Future<void> fetchNews(String category) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final news = await _apiService.fetchNews(category);
      
      switch (category) {
        case 'articles':
          _articles = news;
          break;
        case 'blogs':
          _blogs = news;
          break;
        case 'reports':
          _reports = news;
          break;
      }
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  void loadFavorites() {
    _favorites = HiveService.getAllFavorites();
    notifyListeners();
  }

  Future<void> toggleFavorite(NewsItem item) async {
    if (HiveService.isFavorite(item)) {
      await HiveService.removeFavorite(item);
    } else {
      await HiveService.addFavorite(item);
    }
    loadFavorites();
  }

  bool isFavorite(NewsItem item) {
    return HiveService.isFavorite(item);
  }

  Future<void> removeFavorite(NewsItem item) async {
    await HiveService.removeFavorite(item);
    loadFavorites();
  }
}
