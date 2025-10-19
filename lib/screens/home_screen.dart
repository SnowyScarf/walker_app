import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:walker_app/providers/auth_provider.dart';
import 'package:walker_app/routes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isNavigating = false;

  @override
  void initState() {
    super.initState();
    // Defer listener setup to after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        Provider.of<AuthProvider>(context, listen: false)
            .addListener(_onAuthChanged);
      }
    });
  }

  void _onAuthChanged() {
    if (!mounted || _isNavigating) return;
    
    final auth = Provider.of<AuthProvider>(context, listen: false);
    if (auth.user == null) {
      _isNavigating = true;
      // Use post-frame callback to avoid navigation during build
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          Navigator.of(context)
              .pushNamedAndRemoveUntil(Routes.login, (route) => false);
        }
      });
    }
  }

  @override
  void dispose() {
    Provider.of<AuthProvider>(context, listen: false)
        .removeListener(_onAuthChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Use Selector for more efficient rebuilds
    return Selector<AuthProvider, String?>(
      selector: (_, auth) => auth.user?.uid,
      builder: (context, uid, child) {
        if (uid == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Home'),
            actions: [
              IconButton(
                icon: const Icon(Icons.logout),
                onPressed: () {
                  Provider.of<AuthProvider>(context, listen: false).signOut();
                },
              ),
            ],
          ),
          body: Center(
            child: Text('Welcome, User!\nUID: $uid'),
          ),
        );
      },
    );
  }
}