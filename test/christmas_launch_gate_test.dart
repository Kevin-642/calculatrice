import 'package:calculatrice_cosmique/christmas_launch_gate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('December boundaries repeat every year', () {
    for (final year in [2026, 2027, 2030]) {
      expect(isChristmas(DateTime(year, 11, 30, 23, 59, 59)), isFalse);
      expect(isChristmas(DateTime(year, 12)), isTrue);
      expect(isChristmas(DateTime(year, 12, 31, 23, 59, 59)), isTrue);
      expect(isChristmas(DateTime(year + 1, 1)), isFalse);
    }
  });

  for (final size in [
    const Size(320, 568),
    const Size(844, 390),
    const Size(800, 1280),
  ]) {
    testWidgets('greeting closes without losing state at $size', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(size);
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(
        MaterialApp(
          home: ChristmasLaunchGate(
            now: () => DateTime(2026, 12),
            child: const Scaffold(body: TextField()),
          ),
        ),
      );
      await tester.pump();
      expect(find.text('Continuer'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('Continuer'));
      await tester.pump();
      expect(find.text('Continuer'), findsNothing);
      expect(find.byType(TextField), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('midnight and resume preserve the mounted child', (tester) async {
    var date = DateTime(2026, 11, 30, 23, 59, 59);
    await tester.pumpWidget(
      MaterialApp(
        home: ChristmasLaunchGate(
          now: () => date,
          child: const Scaffold(body: TextField()),
        ),
      ),
    );
    await tester.enterText(find.byType(TextField), '123');
    date = DateTime(2026, 12);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Continuer'), findsOneWidget);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    date = DateTime(2027, 1);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(find.text('Continuer'), findsNothing);
    expect(find.text('123'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('preview outside December closes manually', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ChristmasLaunchGate(
          now: () => DateTime(2027, 6),
          preview: true,
          child: const Scaffold(body: Text('Calculator')),
        ),
      ),
    );
    expect(find.text('Continuer'), findsOneWidget);
    await tester.tap(find.byTooltip('Fermer'));
    await tester.pump();
    expect(find.text('Calculator'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('New Year midnight dismisses the greeting', (tester) async {
    var date = DateTime(2026, 12, 31, 23, 59, 59);
    await tester.pumpWidget(
      MaterialApp(
        home: ChristmasLaunchGate(
          now: () => date,
          child: const Scaffold(body: Text('Calculator')),
        ),
      ),
    );
    date = DateTime(2027, 1);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Continuer'), findsNothing);
    expect(find.text('Calculator'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });
}
