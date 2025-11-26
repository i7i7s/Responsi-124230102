import 'package:hive/hive.dart';

part 'news_item.g.dart';

@HiveType(typeId: 0)
class NewsItem extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String url;

  @HiveField(3)
  final String imageUrl;

  @HiveField(4)
  final String newsSite;

  @HiveField(5)
  final String summary;

  @HiveField(6)
  final String publishedAt;

  @HiveField(7)
  final String category;

  NewsItem({
    required this.id,
    required this.title,
    required this.url,
    required this.imageUrl,
    required this.newsSite,
    required this.summary,
    required this.publishedAt,
    required this.category,
  });

  factory NewsItem.fromJson(Map<String, dynamic> json, String category) {
    return NewsItem(
      id: json['id'],
      title: json['title'] ?? '',
      url: json['url'] ?? '',
      imageUrl: json['image_url'] ?? '',
      newsSite: json['news_site'] ?? '',
      summary: json['summary'] ?? '',
      publishedAt: json['published_at'] ?? '',
      category: category,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'url': url,
      'image_url': imageUrl,
      'news_site': newsSite,
      'summary': summary,
      'published_at': publishedAt,
      'category': category,
    };
  }
}
