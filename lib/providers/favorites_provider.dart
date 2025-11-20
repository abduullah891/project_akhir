import 'package:flutter/foundation.dart';

class FavoritesProvider extends ChangeNotifier {
  final Set<String> _ids = {};
  final Map<String, Map<String, dynamic>> _items = {};

  List<Map<String, dynamic>> get items => _ids.map((id) => _items[id]!).toList();
  bool isFavorite(String id) => _ids.contains(id);

  void toggle(Map<String, dynamic> movie) {
    final id = movie['imdbID'] as String?;
    if (id == null) return;
    if (_ids.contains(id)) {
      _ids.remove(id);
      _items.remove(id);
    } else {
      _ids.add(id);
      _items[id] = movie;
    }
    notifyListeners();
  }
}
