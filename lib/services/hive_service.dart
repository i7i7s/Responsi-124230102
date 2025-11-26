import 'package:hive_flutter/hive_flutter.dart';
import '../models/user.dart';
import '../models/news_item.dart';

class HiveService {
  static const String usersBox = 'users';
  static const String sessionBox = 'session';
  static const String favoritesBox = 'favorites';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(UserAdapter());
    Hive.registerAdapter(NewsItemAdapter());
    await Hive.openBox<User>(usersBox);
    await Hive.openBox<String>(sessionBox);
    await Hive.openBox<NewsItem>(favoritesBox);
  }

  static Box<User> getUsersBox() => Hive.box<User>(usersBox);
  static Box<String> getSessionBox() => Hive.box<String>(sessionBox);
  static Box<NewsItem> getFavoritesBox() => Hive.box<NewsItem>(favoritesBox);

  static Future<bool> register(String username, String password) async {
    final usersBox = getUsersBox();
    
    if (usersBox.values.any((user) => user.username == username)) {
      return false;
    }
    
    final user = User(username: username, password: password);
    await usersBox.add(user);
    return true;
  }

  static Future<bool> login(String username, String password) async {
    final usersBox = getUsersBox();
    
    final user = usersBox.values.firstWhere(
      (user) => user.username == username && user.password == password,
      orElse: () => User(username: '', password: ''),
    );
    
    if (user.username.isNotEmpty) {
      final sessionBox = getSessionBox();
      await sessionBox.put('currentUser', username);
      return true;
    }
    
    return false;
  }

  static String? getCurrentUser() {
    final sessionBox = getSessionBox();
    return sessionBox.get('currentUser');
  }

  static Future<void> logout() async {
    final sessionBox = getSessionBox();
    await sessionBox.delete('currentUser');
  }

  static Future<void> addFavorite(NewsItem item) async {
    final favoritesBox = getFavoritesBox();
    await favoritesBox.put('${item.category}_${item.id}', item);
  }

  static Future<void> removeFavorite(NewsItem item) async {
    final favoritesBox = getFavoritesBox();
    await favoritesBox.delete('${item.category}_${item.id}');
  }

  static bool isFavorite(NewsItem item) {
    final favoritesBox = getFavoritesBox();
    return favoritesBox.containsKey('${item.category}_${item.id}');
  }

  static List<NewsItem> getAllFavorites() {
    final favoritesBox = getFavoritesBox();
    return favoritesBox.values.toList();
  }
}
