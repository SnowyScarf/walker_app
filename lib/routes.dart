import 'package:flutter/material.dart';
import 'package:walker_app/screens/home_screen.dart';
import 'package:walker_app/screens/login_screen.dart';
import 'package:walker_app/screens/splash_screen.dart';

class Routes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String home = '/home';
}

Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case Routes.splash:
      return MaterialPageRoute(builder: (_) => const SplashScreen());
    case Routes.login:
      return MaterialPageRoute(builder: (_) => const LoginScreen());
    case Routes.home:
      return MaterialPageRoute(builder: (_) => const HomeScreen());
    default:
      // Fallback for unknown routes
      return MaterialPageRoute(
        builder: (_) => Scaffold(
          body: Center(child: Text('No route defined for ${settings.name}')),
        ),
      );
  }
}