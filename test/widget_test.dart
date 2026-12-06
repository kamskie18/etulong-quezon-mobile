import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:etulong_quezon/main.dart';
import 'package:etulong_quezon/core/models/application.dart';
import 'package:etulong_quezon/core/providers/app_state.dart';
import 'package:etulong_quezon/core/services/local_data_repository.dart';
import 'package:etulong_quezon/core/services/local_storage.dart';

class _InMemoryStorage implements LocalStorage {
  final Map<String, String> _store = {};

  @override
  Future<String?> read(String key) async => _store[key];

  @override
  Future<void> write(String key, String value) async {
    _store[key] = value;
  }
}

void main() {
  test('LocalDataRepository enforces fixed amounts, sequential stages, and saves across restarts',
      () async {
    final memoryStorage = _InMemoryStorage();
    final repo1 = LocalDataRepository(
      enablePersistence: true,
      storage: memoryStorage,
    );

    // Submit Medical Assistance -> amount must be fixed at 5000
    final created = await repo1.submitApplication(
      applicantName: 'Juan Dela Cruz',
      mobileNumber: '09171234567',
      barangay: 'Poblacion (Kiokong)',
      assistanceType: AssistanceType.medicalAssistance,
    );
    expect(created.requestedAmount, 5000.0);
    expect(created.status, ApplicationStatus.received);

    // Jumping stages (Received -> Ready for Release) must throw
    expect(
      () => repo1.updateApplicationStatus(
        referenceNumber: created.referenceNumber,
        newStatus: ApplicationStatus.readyForRelease,
        staffName: 'Francis Roy Veranda',
        office: 'Office of Barangay Affairs',
        note: 'Attempted skip',
      ),
      throwsStateError,
    );

    // Sequential step (Received -> Under Review) succeeds
    await repo1.updateApplicationStatus(
      referenceNumber: created.referenceNumber,
      newStatus: ApplicationStatus.underReview,
      staffName: 'Francis Roy Veranda',
      office: 'Office of Barangay Affairs',
      note: 'Step 2 started',
    );

    // Re-instantiate repository from the same storage -> changes persist!
    final repo2 = LocalDataRepository(
      enablePersistence: true,
      storage: memoryStorage,
    );
    final loadedApps = await repo2.getApplications();
    final reloaded = loadedApps.firstWhere(
      (a) => a.referenceNumber == created.referenceNumber,
    );
    expect(reloaded.status, ApplicationStatus.underReview);
    expect(reloaded.requestedAmount, 5000.0);
  });

  testWidgets('Full Welcome -> Language -> Login -> Resident, Staff, Admin flow with zero overflow',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 720);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(
      ETulongQuezonApp(
        appState: AppState(
          repository: LocalDataRepository(enablePersistence: false),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // 1. Welcome screen
    expect(find.text('eTulong-Quezon'), findsOneWidget);
    await tester.tap(find.text('Pagsugod'));
    await tester.pumpAndSettle();

    // 2. Language Selection screen -> switch to English
    expect(find.text('Pilia ang Imong Pinulongan'), findsOneWidget);
    await tester.ensureVisible(find.text('English'));
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('Choose Your Language'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // 3. Login as Resident
    await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
    await tester.pumpAndSettle();
    expect(find.text('Your Application Overview'), findsOneWidget);
    expect(find.text('Juan Dela Cruz'), findsOneWidget);

    // Open Requirements Guide and verify readable highlight section
    await tester.scrollUntilVisible(find.text('Requirements Guide'), 200);
    await tester.tap(find.text('Requirements Guide'));
    await tester.pumpAndSettle();
    expect(find.text('Important Preparation Guide'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Open Apply for Aid -> Cash Assistance -> verify fixed amount (non-editable)
    await tester.scrollUntilVisible(find.text('Apply for Aid'), 200);
    await tester.tap(find.text('Apply for Aid'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cash Assistance'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apply for Aid').last);
    await tester.pumpAndSettle();
    expect(find.text('Fixed Assistance Amount'), findsOneWidget);
    expect(find.text('₱3000'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Open Updates tab -> tap notification to open detail sheet
    await tester.tap(find.text('Updates'));
    await tester.pumpAndSettle();
    expect(find.text('Tap any update below to view the full details.'), findsOneWidget);
    await tester.tap(find.text('Ready for Release (TQ-2026-0788)'));
    await tester.pumpAndSettle();
    expect(find.text('Close'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();

    // Settings -> Enable Large Text Mode -> Sign Out
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
        find.text('Large Text Mode (40+ Friendly)'), 200);
    await tester.tap(find.text('Large Text Mode (40+ Friendly)'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Sign Out'), 200);
    await tester.tap(find.text('Sign Out'));
    await tester.pumpAndSettle();

    // 4. Sign in as Staff -> check sequential stage button
    await tester.ensureVisible(find.text('Staff'));
    await tester.tap(find.text('Staff'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.widgetWithText(ElevatedButton, 'Sign In'));
    await tester.tap(find.widgetWithText(ElevatedButton, 'Sign In'));
    await tester.pumpAndSettle();
    expect(find.text('Francis Roy Veranda'), findsOneWidget);

    await tester.tap(find.text('TQ-2026-0812'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Advance to Next Stage'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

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
  });
}
