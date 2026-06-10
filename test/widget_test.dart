import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:sproutquest/main.dart';
import 'package:sproutquest/models/reward_model.dart';
import 'package:sproutquest/utils/app_config.dart';

void main() {
  setUp(() {
    isTestingMode = true;
  });

  tearDown(() {
    isTestingMode = false;
  });

  testWidgets('SproutQuest home screen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => RewardModel()),
        ],
        child: const SproutQuestApp(),
      ),
    );

    // Pump once with zero duration to flush the zero-duration Timer
    // that flutter_animate uses internally in _AnimateState._restart.
    // Then pump again to advance the one-shot animations past completion.
    await tester.pump(Duration.zero);
    await tester.pump(const Duration(seconds: 2));

    // Verify core home-screen elements are rendered
    expect(find.text('SproutQuest!'), findsOneWidget);
    expect(find.text('Balloon Pop'), findsOneWidget);
    expect(find.text('Nature Hunt'), findsOneWidget);
  });
}
