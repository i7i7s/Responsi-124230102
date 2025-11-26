import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_item.dart';

class ApiService {
  static const String baseUrl = 'https://api.spaceflightnewsapi.net/v4';

  Future<List<NewsItem>> fetchNews(String category) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/$category'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final results = data['results'] as List;
        return results
            .map((item) => NewsItem.fromJson(item, category))
            .toList();
      } else {
        throw Exception('Failed to load news');
      }
    } catch (e) {
      throw Exception('Error fetching news: $e');
    }
  }

  Future<NewsItem> fetchNewsDetail(String category, int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/$category/$id'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return NewsItem.fromJson(data, category);
      } else {
        throw Exception('Failed to load news detail');
      }
    } catch (e) {
      throw Exception('Error fetching news detail: $e');
    }
  }
}
