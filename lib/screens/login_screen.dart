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
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Consumer<AuthProvider>(
          builder: (context, auth, child) {
            if (auth.loading) {
              return const Center(child: CircularProgressIndicator());
            }

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Display name (optional)',
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () async {
                    final navigator = Navigator.of(context);
                    final name = _nameController.text.trim();
                    if (name.isEmpty) {
                      await auth.signInAnonymously();
                    } else {
                      await auth.signInWithDisplayName(name);
                    }
                    if (!mounted) return;
                    navigator.pushReplacementNamed(Routes.home);
                  },
                  child: const Text('Sign In'),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () async {
                    final navigator = Navigator.of(context);
                    await auth.signInAnonymously();
                    if (!mounted) return;
                    navigator.pushReplacementNamed(Routes.home);
                  },
                  child: const Text('Sign in anonymously'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}