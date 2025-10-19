import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:walker_app/providers/auth_provider.dart';
import 'package:walker_app/widgets/avatar.dart';
import 'package:flutter/services.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _controller = TextEditingController();
  late AuthProvider _auth;

  @override
  void initState() {
    super.initState();
    // Initialize auth and controller once
    _auth = AuthProvider();
    // We'll replace _auth with the provided one in didChangeDependencies
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Obtain provided AuthProvider and ensure controller is initialized only once
    final provided = Provider.of<AuthProvider>(context);
    if (!identical(provided, _auth)) {
      _auth = provided;
      _controller.text = _auth.displayName ?? '';
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: InitialsAvatar(name: _auth.displayName, size: 96)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: SelectableText('UID: ${_auth.user?.uid ?? 'Not signed in'}')),
                IconButton(
                  icon: const Icon(Icons.copy),
                  onPressed: _auth.user == null
                      ? null
                      : () async {
              final messenger = ScaffoldMessenger.of(context);
              await Clipboard.setData(
                ClipboardData(text: _auth.user!.uid));
              if (!mounted) return;
              messenger.showSnackBar(
                const SnackBar(content: Text('UID copied')));
                        },
                )
              ],
            ),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(labelText: 'Display name'),
            ),
            const SizedBox(height: 12),
            Row(children: [
              ElevatedButton(
                onPressed: () async {
                  final messenger = ScaffoldMessenger.of(context);
                  final newName = _controller.text.trim();
                  await _auth.setDisplayName(newName);
                  if (!mounted) return;
                  messenger.showSnackBar(
                    const SnackBar(content: Text('Display name saved')),
                  );
                },
                child: const Text('Save'),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: _auth.user == null
                    ? null
                    : () async {
                        final navigator = Navigator.of(context);
                        await _auth.signOut();
                        if (!mounted) return;
                        navigator.pushReplacementNamed('/login');
                      },
                child: const Text('Sign out'),
              ),
            ])
          ],
        ),
      ),
    );
  }
}
