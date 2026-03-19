import 'package:flutter/material.dart';
import 'dart:async';
import 'package:buzzerbeater/models/game_state.dart';
import 'package:buzzerbeater/models/game_mechanics.dart';

void main() {
  runApp(const BuzzerBeaterApp());
}

class BuzzerBeaterApp extends StatelessWidget {
  const BuzzerBeaterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Buzzer Beater',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final GameState _gameState = GameState();
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _gameState.setTeam('Bulls');
    _startGame();
  }

  void _startGame() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_gameState.isGameOver) {
        timer.cancel();
      } else {
        _gameState.tick();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _gameState.dispose();
    super.dispose();
  }

  void _shoot() {
    if (_gameState.isGameOver) return;
    
    // Simulate accuracy based on some random or basic logic.
    // In a real game, this would depend on gesture timing.
    // Here we just simulate a good shot for the test UI.
    final points = GameMechanics.calculateShot(0.85); // good shot -> 2 pts
    _gameState.addScore(points);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buzzer Beater'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListenableBuilder(
        listenable: _gameState,
        builder: (context, child) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  'Team: ${_gameState.team}',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 20),
                Text(
                  'Score',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(
                  '${_gameState.score}',
                  style: Theme.of(context).textTheme.displayLarge,
                ),
                const SizedBox(height: 40),
                Text(
                  'Time Left: ${_gameState.timeLeft}s',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: _gameState.timeLeft <= 10 ? Colors.red : Colors.black,
                  ),
                ),
                if (_gameState.isGameOver) ...[
                  const SizedBox(height: 20),
                  const Text('GAME OVER!', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.red)),
                ]
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _gameState.isGameOver ? null : _shoot,
        tooltip: 'Shoot',
        icon: const Icon(Icons.sports_basketball),
        label: const Text('SHOOT'),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
