import 'package:flutter_test/flutter_test.dart';
import 'package:novaflix/main.dart';

void main() {
  testWidgets('NovaFlix splash screen shows logo', (WidgetTester tester) async {
    await tester.pumpWidget(const NovaFlixApp());

    expect(find.text('NOVAFLIX'), findsOneWidget);
    expect(find.text('STREAM WITHOUT LIMITS'), findsOneWidget);

    // Advance past the splash delay so no timers remain pending.
    await tester.pump(const Duration(seconds: 3));
  });
}
