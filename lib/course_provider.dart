import 'package:flutter/foundation.dart';

/// Tahap 6: CourseProvider dipasang pada widget tree via ChangeNotifierProvider
class CourseProvider extends ChangeNotifier {
  final Set<String> favorites = {'MOB01', 'MOB05'};
  int notifyCount = 0;

  bool isFavorite(String code) => favorites.contains(code);

  void toggleFavorite(String code) {
    if (favorites.contains(code)) {
      favorites.remove(code);
    } else {
      favorites.add(code);
    }
    notifyCount++;
    notifyListeners();
  }
}
