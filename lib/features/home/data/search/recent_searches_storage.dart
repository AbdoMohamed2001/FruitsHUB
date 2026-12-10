import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/services/shared_prefs_services.dart';

/// The user's last searches on this phone (per account), newest first.
abstract class RecentSearchesStorage {
  static const maxItems = 10;

  static String get _key =>
      'recent_searches_${FirebaseAuth.instance.currentUser?.uid ?? 'guest'}';

  static List<String> read() => Prefs.getStringList(_key) ?? [];

  /// Moves [query] to the top (no duplicates, ignoring case); keeps 10.
  static Future<List<String>> add(String query) async {
    final q = query.trim();
    if (q.isEmpty) return read();
    final list = read()
      ..removeWhere((item) => item.toLowerCase() == q.toLowerCase())
      ..insert(0, q);
    final trimmed = list.take(maxItems).toList();
    await Prefs.setStringList(_key, trimmed);
    return trimmed;
  }

  static Future<List<String>> remove(String query) async {
    final list = read()..remove(query);
    await Prefs.setStringList(_key, list);
    return list;
  }

  static Future<void> clear() => Prefs.setStringList(_key, const []);
}
