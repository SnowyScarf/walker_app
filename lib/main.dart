import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:walker_app/providers/auth_provider.dart';
import 'package:walker_app/providers/theme_provider.dart';
import 'package:walker_app/routes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Provides authentication state to the entire app
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(builder: (context, theme, _) {
        return MaterialApp(
          title: 'Walker App',
          theme: ThemeData(
            primarySwatch: Colors.blue,
            useMaterial3: true,
            brightness: theme.isDark ? Brightness.dark : Brightness.light,
          ),
          // Start at the splash screen
          initialRoute: '/splash',
          // Let the router handle all navigation
          onGenerateRoute: generateRoute,
        );
      }),
    );
  }
}