class GameMechanics {
  static int calculateShot(double accuracy) {
    if (accuracy >= 0.9) return 3;
    if (accuracy >= 0.5) return 2;
    return 0;
  }
}
