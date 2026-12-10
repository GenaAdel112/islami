import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:islami/features/home/presentation/home_screen.dart';
import 'package:islami/features/onboarding/presentation/intro_screen.dart';
import 'package:islami/features/splash/presentation/splash_screen_1.dart';
import 'package:islami/main.dart';

void main() {
  testWidgets(
    'SplashScreen -> SplashScreen1 -> IntroScreen -> Finish opens HomeScreen',
    (tester) async {
      await tester.pumpWidget(const IslamiApp());

      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      expect(find.byType(SplashScreen1), findsOneWidget);
      expect(find.text('Supervised by Mohamed Nabil'), findsOneWidget);

      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(find.byType(IntroScreen), findsOneWidget);
      expect(find.text('Welcome To Islmi App'), findsOneWidget);

      for (var i = 0; i < 4; i++) {
        await tester.tap(find.text('Next'));
        await tester.pumpAndSettle();
      }

      expect(find.text('Holy Quran Radio'), findsOneWidget);
      await tester.tap(find.text('Finish'));
      await tester.pumpAndSettle();

      expect(find.byType(HomeScreen), findsOneWidget);
    },
  );

  testWidgets('Quran tab opens SouraDetailsScreen and Sebha changes zekr', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    expect(find.text('Suras List'), findsOneWidget);
    await tester.tap(find.text('Al-Fatiha').last);
    await tester.pumpAndSettle();
    expect(find.text('Al-Fatiha'), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('nav_sebha')));
    await tester.pumpAndSettle();

    expect(find.text('سبحان الله'), findsOneWidget);
    for (var i = 0; i < 33; i++) {
      await tester.tap(find.text('سبحان الله'));
      await tester.pump();
    }
    expect(find.text('0'), findsOneWidget);
    expect(find.text('الحمد لله'), findsOneWidget);
  });

  testWidgets('Hadith, Radio, and Time tabs render without layout errors', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    await tester.tap(find.byKey(const ValueKey('nav_hadith')));
    await tester.pumpAndSettle();
    expect(find.text('الحديث الأول'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('nav_radio')));
    await tester.pumpAndSettle();
    expect(find.text('Radio Ibrahim Al-Akdar'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('nav_time')));
    await tester.pumpAndSettle();
    expect(find.text('Pray Time'), findsOneWidget);
    expect(find.text('Evening Azkar'), findsOneWidget);
  });
}
