import 'package:flutter/foundation.dart';

/// Tahap 5: ChangeNotifier dan notifyListeners()
class CourseState extends ChangeNotifier {
  final Set<String> favorites = {'MOB01', 'MOB05'};

  bool isFavorite(String code) => favorites.contains(code);

  void toggleFavorite(String id) {
    if (favorites.contains(id)) {
      favorites.remove(id);
    } else {
      favorites.add(id);
    }
    notifyListeners();
  }
}
