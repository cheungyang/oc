import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:buzzerbeater/main.dart';

void main() {
  testWidgets('Buzzer Beater initial UI and shooting test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const BuzzerBeaterApp());

    // Verify initial state.
    expect(find.text('Team: Bulls'), findsOneWidget);
    expect(find.text('0'), findsOneWidget); // Score is 0
    expect(find.text('Time Left: 60s'), findsOneWidget); // 60s
    expect(find.text('GAME OVER!'), findsNothing);

    // Tap the 'SHOOT' button and trigger a frame.
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();

    // Verify score went up. GameMechanics.calculateShot(0.85) returns 2 points.
    expect(find.text('2'), findsOneWidget);
    
    // Check if score changed from 0
    expect(find.text('0'), findsNothing);
  });
}
