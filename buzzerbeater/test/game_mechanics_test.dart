import 'package:flutter_test/flutter_test.dart';
import 'package:buzzerbeater/models/game_mechanics.dart';

void main() {
  group('Game Mechanics Tests', () {
    test('Perfect shot calculates correctly', () {
      final points = GameMechanics.calculateShot(1.0); // 1.0 is perfect timing
      expect(points, 3);
    });

    test('Good shot calculates correctly', () {
      final points = GameMechanics.calculateShot(0.8); // 0.8 is good timing
      expect(points, 2);
    });

    test('Missed shot calculates correctly', () {
      final points = GameMechanics.calculateShot(0.3); // 0.3 is poor timing
      expect(points, 0);
    });
  });
}
