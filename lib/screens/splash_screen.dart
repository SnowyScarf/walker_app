import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:walker_app/providers/auth_provider.dart';
import 'package:walker_app/routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();
    // Wait for first frame, then navigate
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigate();
    });
  }

  Future<void> _navigate() async {
    if (_hasNavigated) return;

    // Shorter delay - the frame drops suggest we should get to home faster
    await Future.delayed(const Duration(milliseconds: 500));

    if (!mounted) return;

    _hasNavigated = true;
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    // Use pushReplacementNamed for cleaner navigation
    final route = authProvider.user != null ? Routes.home : Routes.login;
    
    if (mounted) {
      Navigator.of(context).pushReplacementNamed(route);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text('Loading Walker App...'),
          ],
        ),
      ),
    );
  }
}