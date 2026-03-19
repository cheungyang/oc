import 'package:flutter/foundation.dart';

class GameState extends ChangeNotifier {
  int _score = 0;
  int _timeLeft = 60;
  String _team = 'Unknown';

  int get score => _score;
  int get timeLeft => _timeLeft;
  String get team => _team;
  bool get isGameOver => _timeLeft <= 0;

  void setTeam(String team) {
    _team = team;
    notifyListeners();
  }

  void addScore(int points) {
    if (!isGameOver) {
      _score += points;
      notifyListeners();
    }
  }

  void tick() {
    if (_timeLeft > 0) {
      _timeLeft--;
      notifyListeners();
    }
  }
}
