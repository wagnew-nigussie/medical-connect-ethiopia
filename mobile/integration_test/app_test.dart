import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:medical_connect_ethiopia/main.dart' as app;

// Captures real UI screenshots (login/home) against the seeded
// backend on localhost:5000. Run with:
//   flutter drive -d linux -t integration_test/app_test.dart
void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('capture login and home screenshots', (tester) async {
    app.main();
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(milliseconds: 600));

    await binding.takeScreenshot('01_login');

    final fields = find.byType(TextField);
    if (fields.evaluate().length < 2) {
      fail('Login screen fields not found');
    }
    await tester.enterText(fields.first, '+251900000005');
    await tester.enterText(fields.at(1), 'Patient@123');
    await tester.tap(find.text('Sign In'));

    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 700));
      if (find.text('Home').evaluate().isNotEmpty) break;
    }
    await binding.takeScreenshot('02_home');
  });
}
