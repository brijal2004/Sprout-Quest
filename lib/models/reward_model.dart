import 'package:flutter/foundation.dart';

class RewardModel extends ChangeNotifier {
  int _totalStars = 0;
  int _flowersFound = 0;
  bool _soundEnabled = true;
  final List<String> _unlockedBadges = [];

  int get totalStars => _totalStars;
  int get flowersFound => _flowersFound;
  bool get soundEnabled => _soundEnabled;
  List<String> get unlockedBadges => List.unmodifiable(_unlockedBadges);

  bool get isHuntComplete => _flowersFound >= 5;

  void addStars(int amount) {
    if (amount <= 0) return;
    _totalStars += amount;
    notifyListeners();
  }

  void incrementFlowers() {
    if (_flowersFound < 5) {
      _flowersFound++;
      addStars(10); // Award 10 stars for finding a flower!
      if (_flowersFound == 5) {
        unlockBadge('Golden Flower Badge');
      }
      notifyListeners();
    }
  }

  void resetHunt() {
    _flowersFound = 0;
    notifyListeners();
  }

  void toggleSound() {
    _soundEnabled = !_soundEnabled;
    notifyListeners();
  }

  void unlockBadge(String badgeName) {
    if (!_unlockedBadges.contains(badgeName)) {
      _unlockedBadges.add(badgeName);
      notifyListeners();
    }
  }

  void clearAll() {
    _totalStars = 0;
    _flowersFound = 0;
    _unlockedBadges.clear();
    notifyListeners();
  }
}
