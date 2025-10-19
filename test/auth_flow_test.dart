import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:walker_app/providers/auth_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:walker_app/routes.dart';

void main() {
  testWidgets('login with display name navigates to home and shows name',
      (WidgetTester tester) async {
    // Provide a mock SharedPreferences instance for the test environment.
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(
      ChangeNotifierProvider<AuthProvider>(
        create: (_) => AuthProvider(),
        child: MaterialApp(
          initialRoute: Routes.login,
          onGenerateRoute: generateRoute,
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Find display name TextField on login screen
    final nameField = find.byType(TextField);
    expect(nameField, findsOneWidget);

    await tester.enterText(nameField, 'Tester');
    await tester.tap(find.text('Sign In'));

    // Some async work happens during sign-in; poll for the Home screen
    var found = false;
    for (var i = 0; i < 50; i++) {
      await tester.pump(const Duration(milliseconds: 100));
      if (find.textContaining('Welcome, Tester!').evaluate().isNotEmpty) {
        found = true;
        break;
      }
    }

    expect(found, isTrue, reason: 'Home screen did not appear after sign-in');
    // UID should be visible
    expect(find.textContaining('UID:'), findsOneWidget);
  });
}
