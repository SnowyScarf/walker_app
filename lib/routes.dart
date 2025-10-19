import 'package:flutter/material.dart';
import 'package:walker_app/screens/home_screen.dart';
import 'package:walker_app/screens/login_screen.dart';
import 'package:walker_app/screens/splash_screen.dart';
import 'package:walker_app/screens/profile_screen.dart';
import 'package:walker_app/screens/settings_screen.dart';

class Routes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String settings = '/settings';
}

Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case Routes.splash:
      return MaterialPageRoute(builder: (_) => const SplashScreen());
    case Routes.login:
      return MaterialPageRoute(builder: (_) => const LoginScreen());
    case Routes.home:
      return MaterialPageRoute(builder: (_) => const HomeScreen());
    case Routes.profile:
      return MaterialPageRoute(builder: (_) => const ProfileScreen());
    case Routes.settings:
      return MaterialPageRoute(builder: (_) => const SettingsScreen());
    default:
      // Fallback for unknown routes
      return MaterialPageRoute(
        builder: (_) => Scaffold(
          body: Center(child: Text('No route defined for ${settings.name}')),
        ),
      );
  }
}