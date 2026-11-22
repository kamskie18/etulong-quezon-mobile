import 'package:flutter_test/flutter_test.dart';
import 'package:etulong_quezon/main.dart';

void main() {
  testWidgets('eTulong-Quezon app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ETulongQuezonApp());
    await tester.pumpAndSettle();

    // Verify welcome screen loads with eTulong-Quezon
    expect(find.text('eTulong-Quezon'), findsOneWidget);
  });
}
