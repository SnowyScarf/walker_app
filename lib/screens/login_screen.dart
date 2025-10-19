import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:walker_app/providers/auth_provider.dart';
import 'package:walker_app/routes.dart'; // Import routes

// Convert to StatefulWidget to listen for auth changes
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  void initState() {
    super.initState();
    // Listen for auth changes to navigate
    Provider.of<AuthProvider>(context, listen: false)
        .addListener(_onAuthChanged);
  }

  void _onAuthChanged() {
    // We only care about listen: false here, as we're in a method
    final auth = Provider.of<AuthProvider>(context, listen: false);
    if (auth.user != null) {
      // User just logged in, go to home
      Navigator.of(context).pushReplacementNamed(Routes.home);
    }
  }

  @override
  void dispose() {
    // Clean up the listener
    Provider.of<AuthProvider>(context, listen: false)
        .removeListener(_onAuthChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: Center(
        // Consumer still handles rebuilding the button
        child: Consumer<AuthProvider>(
          builder: (context, auth, child) {
            // Show loading spinner if auth is in progress
            if (auth.loading) {
              return const CircularProgressIndicator();
            }

            // Show sign-in button
            return ElevatedButton(
              onPressed: () {
                // Call the provider method
                auth.signInAnonymously();
              },
              child: const Text('Sign In Anonymously'),
            );
          },
        ),
      ),
    );
  }
}