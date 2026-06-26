import 'package:flutter_test/flutter_test.dart';
import 'package:chef/main.dart';

void main() {
  testWidgets('ChefCompanion App Launch test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ChefCompanionApp());

    // Verify that the splash screen loads and shows the branding subtitle
    expect(find.text('Cook with what you have.'), findsOneWidget);
  });
}

