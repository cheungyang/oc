import 'package:flutter_test/flutter_test.dart';
import 'package:buzzerbeater/models/game_state.dart';

void main() {
  group('GameState Tests', () {
    test('Initial state is correct', () {
      final gameState = GameState();
      expect(gameState.score, 0);
      expect(gameState.timeLeft, 60);
      expect(gameState.team, 'Unknown');
      expect(gameState.isGameOver, false);
    });

    test('Selecting team updates state', () {
      final gameState = GameState();
      gameState.setTeam('Bulls');
      expect(gameState.team, 'Bulls');
    });

    test('Adding score works correctly', () {
      final gameState = GameState();
      gameState.addScore(2);
      expect(gameState.score, 2);
      gameState.addScore(3);
      expect(gameState.score, 5);
    });

    test('Tick decreases time', () {
      final gameState = GameState();
      gameState.tick();
      expect(gameState.timeLeft, 59);
    });

    test('Game over when time reaches 0', () {
      final gameState = GameState();
      for (int i = 0; i < 60; i++) {
        gameState.tick();
      }
      expect(gameState.timeLeft, 0);
      expect(gameState.isGameOver, true);
    });
  });
}
