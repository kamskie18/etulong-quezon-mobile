import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:etulong_quezon/main.dart';

void main() {
  testWidgets('Welcome -> Language -> Login -> Resident, Staff, Admin flow with zero overflow',
      (WidgetTester tester) async {
    // Test on a compact 360x720 mobile screen to catch any overflow issues
    tester.view.physicalSize = const Size(360, 720);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(const ETulongQuezonApp());
    await tester.pumpAndSettle();

    // 1. Welcome screen loads cleanly
    expect(find.text('eTulong-Quezon'), findsOneWidget);
    await tester.tap(find.text('Pagsugod'));
    await tester.pumpAndSettle();

    // 2. Language Selection screen appears; switch to English and continue
    expect(find.text('Pilia ang Imong Pinulongan'), findsOneWidget);
    await tester.ensureVisible(find.text('English'));
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('Choose Your Language'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // 3. Login screen -> Sign in as Resident (default quick-fill)
    expect(find.text('Sign In'), findsWidgets);
    await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
    await tester.pumpAndSettle();

    // Resident Dashboard loads with stacked overview & clean tabs
    expect(find.text('Your Application Overview'), findsOneWidget);
    expect(find.text('Juan Dela Cruz'), findsOneWidget);

    // Navigate through Resident tabs (Applications, Updates, Settings)
    await tester.tap(find.text('Applications'));
    await tester.pumpAndSettle();
    expect(find.text('TQ-2026-0812'), findsOneWidget);

    await tester.tap(find.text('Updates'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    // Enable Senior Large Text Mode and confirm zero overflow
    await tester.scrollUntilVisible(
        find.text('Large Text Mode (40+ Friendly)'), 200);
    await tester.tap(find.text('Large Text Mode (40+ Friendly)'));
    await tester.pumpAndSettle();

    // Sign out back to Login
    await tester.scrollUntilVisible(find.text('Sign Out'), 200);
    await tester.tap(find.text('Sign Out'));
    await tester.pumpAndSettle();

    // 4. Sign in as Staff
    await tester.ensureVisible(find.text('Staff'));
    await tester.tap(find.text('Staff'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.widgetWithText(ElevatedButton, 'Sign In'));
    await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
    await tester.pumpAndSettle();
    expect(find.text('Francis Roy Veranda'), findsOneWidget);

    // Open Scanner skeleton tab and Settings tab
    await tester.tap(find.text('Scanner'));
    await tester.pump();
    expect(find.text('Scope & Limitations: Skeleton Preview Only'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Sign Out'), 200);
    await tester.tap(find.text('Sign Out'));
    await tester.pumpAndSettle();

    // 5. Sign in as Admin
    await tester.ensureVisible(find.text('Admin'));
    await tester.tap(find.text('Admin'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.widgetWithText(ElevatedButton, 'Sign In'));
    await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
    await tester.pumpAndSettle();
    expect(find.text('Admin Console'), findsOneWidget);
    expect(find.text('Kamil Cairbre Cloma'), findsOneWidget);

    // Open Audit Logs tab
    await tester.tap(find.text('Audit Logs'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Audit Entries'), findsOneWidget);
  });
}
