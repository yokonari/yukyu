import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yukyu/screens/onboarding/pages/onboarding_start_page.dart';

void main() {
  testWidgets('開始ページはPOC対象の導線だけを表示する', (tester) async {
    var started = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: OnboardingStartPage(onFirstTime: () => started = true),
        ),
      ),
    );

    expect(find.text('はじめて使う'), findsOneWidget);
    expect(find.text('データを引き継ぐ'), findsNothing);

    await tester.tap(find.text('はじめて使う'));
    expect(started, isTrue);
  });
}
