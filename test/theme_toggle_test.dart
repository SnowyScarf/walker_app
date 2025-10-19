import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import 'package:walker_app/screens/settings_screen.dart';
import 'package:walker_app/providers/theme_provider.dart';

void main() {
  testWidgets('theme toggle persists and updates app theme', (tester) async {
    // Start with empty preferences
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ],
        child: const MaterialApp(home: SettingsScreen()),
      ),
    );

    // Wait for ThemeProvider to load prefs
    await tester.pumpAndSettle();

  // Find the switch and toggle it
    final switchFinder = find.byType(SwitchListTile);
    expect(switchFinder, findsOneWidget);
    await tester.tap(switchFinder);
    await tester.pumpAndSettle();

    // Confirm that the provider has isDark true
    final themeProvider = Provider.of<ThemeProvider>(
      tester.element(find.byType(SwitchListTile)),
      listen: false,
    );
    expect(themeProvider.isDark, isTrue);

    // Recreate the provider to simulate app restart and verify persisted value
    await tester.pumpWidget(Container());
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ],
        child: Consumer<ThemeProvider>(builder: (context, theme, _) {
          return MaterialApp(
            theme: ThemeData(brightness: theme.isDark ? Brightness.dark : Brightness.light),
            home: const Scaffold(body: Center(child: Text('App root'))),
          );
        }),
      ),
    );
    await tester.pumpAndSettle();

    final themeProvider2 = Provider.of<ThemeProvider>(
      tester.element(find.byType(MaterialApp)),
      listen: false,
    );
    expect(themeProvider2.isDark, isTrue);
  });
}
