import 'package:flutter/material.dart';

class InitialsAvatar extends StatelessWidget {
  final String? name;
  final double size;

  const InitialsAvatar({super.key, this.name, this.size = 48});

  String _initials(String? name) {
    if (name == null || name.trim().isEmpty) return '?';
    final parts = name.trim().split(RegExp(r"\s+"));
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1)).toUpperCase();
  }

  Color _colorForName(String? name) {
    final colors = [
      Colors.blue,
      Colors.indigo,
      Colors.teal,
      Colors.deepPurple,
      Colors.orange,
      Colors.pink,
      Colors.green,
      Colors.brown,
    ];
    if (name == null || name.isEmpty) return Colors.grey;
    final hash = name.runes.fold(0, (int a, int b) => a + b);
    return colors[hash % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    final initials = _initials(name);
    final bg = _colorForName(name);
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: bg,
      child: Text(
        initials,
        style: TextStyle(
          color: Colors.white,
          fontSize: size * 0.4,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
