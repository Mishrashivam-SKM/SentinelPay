import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sentinelpay_ai/app/app.dart';

void main() {
  testWidgets('App launches and displays splash page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(child: SentinelPayApp()),
    );

    // Verify app launches (splash placeholder renders)
    expect(find.text('SentinelPay'), findsOneWidget);
  });
}
