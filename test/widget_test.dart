// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:walker_app/routes.dart';
import 'package:walker_app/providers/auth_provider.dart' as app_auth;

// Fake auth provider used in tests to avoid initializing Firebase.
// In tests we can use the real AuthProvider but disable its auto-listener
// to avoid initializing Firebase.


void main() {
  testWidgets('App shows splash screen', (WidgetTester tester) async {
    // Use a FakeAuthProvider so tests don't depend on Firebase.
    // Build a minimal app using the project's routing so SplashScreen can
    // navigate without requiring Firebase.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => app_auth.AuthProvider(autoListen: false)),
        ],
        child: MaterialApp(
          initialRoute: Routes.splash,
          onGenerateRoute: generateRoute,
        ),
      ),
    );

    // The app shows a splash screen with a loading message.
    expect(find.text('Loading Walker App...'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Advance time to let the splash delay complete and navigation occur.
    await tester.pump(const Duration(milliseconds: 600));
    // Let any pending animations/navigation finish.
    await tester.pumpAndSettle();

    // After navigation, the Login screen should be shown by default (no user).
    expect(find.text('Login'), findsOneWidget);
    // The LoginScreen now shows a primary 'Sign In' button and a
    // secondary 'Sign in anonymously' text button.
    expect(find.text('Sign In'), findsOneWidget);
    expect(find.text('Sign in anonymously'), findsOneWidget);
  });
}
