import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';
import 'package:walker_app/providers/auth_provider.dart';
import 'package:walker_app/routes.dart';
import 'package:walker_app/widgets/avatar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isNavigating = false;
  AuthProvider? _authRef;

  @override
  void initState() {
    super.initState();
    // Defer listener setup to after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _authRef = Provider.of<AuthProvider>(context, listen: false);
        _authRef?.addListener(_onAuthChanged);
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
    // Use stored reference to avoid looking up ancestors during dispose.
    _authRef?.removeListener(_onAuthChanged);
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

        final displayName = Provider.of<AuthProvider>(context).displayName;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Home'),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings),
                onPressed: () {
                  Navigator.of(context).pushNamed(Routes.settings);
                },
              ),
              IconButton(
                icon: const Icon(Icons.person),
                onPressed: () {
                  Navigator.of(context).pushNamed(Routes.profile);
                },
              ),
              IconButton(
                icon: const Icon(Icons.copy),
                tooltip: 'Copy UID',
                onPressed: () async {
                  final messenger = ScaffoldMessenger.of(context);
                  await Clipboard.setData(ClipboardData(text: uid));
                  if (!mounted) return;
                  messenger.showSnackBar(
                    const SnackBar(content: Text('UID copied to clipboard')),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.logout),
                onPressed: () {
                  Provider.of<AuthProvider>(context, listen: false).signOut();
                },
              ),
            ],
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InitialsAvatar(name: displayName, size: 72),
                const SizedBox(height: 12),
                Text(
                  displayName == null || displayName.isEmpty
                      ? 'Welcome, User!'
                      : 'Welcome, $displayName!',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 8),
                SelectableText('UID: $uid'),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  icon: const Icon(Icons.copy),
                  label: const Text('Copy UID'),
                  onPressed: () async {
                    final messenger = ScaffoldMessenger.of(context);
                    await Clipboard.setData(ClipboardData(text: uid));
                    if (!mounted) return;
                    messenger.showSnackBar(
                      const SnackBar(content: Text('UID copied to clipboard')),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}