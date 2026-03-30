import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/vscode_theme.dart';

class SpecialKeyboard extends StatelessWidget {
  const SpecialKeyboard({super.key});

  static const List<String> keys = [
    'Tab', ':', '(', ')', '[', ']', '{', '}',
    '=', '->', '**', '#', '"', "'", ',', '.',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      color: VSCodeTheme.bgTertiary,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
        itemCount: keys.length,
        separatorBuilder: (_, __) => const SizedBox(width: 5),
        itemBuilder: (context, i) => _Key(label: keys[i]),
      ),
    );
  }
}

class _Key extends StatefulWidget {
  final String label;
  const _Key({required this.label});

  @override
  State<_Key> createState() => _KeyState();
}

class _KeyState extends State<_Key> {
  bool _pressed = false;

  void _onTap() {
    setState(() => _pressed = true);
    HapticFeedback.lightImpact();
    Future.delayed(const Duration(milliseconds: 150), () {
      if (mounted) setState(() => _pressed = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
        decoration: BoxDecoration(
          color: _pressed ? VSCodeTheme.accent : const Color(0xFF3C3C3C),
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: _pressed ? VSCodeTheme.accent : const Color(0xFF555555),
            width: 0.5,
          ),
        ),
        child: Text(
          widget.label,
          style: TextStyle(
            fontFamily: 'monospace',
            fontSize: 12,
            color: _pressed ? Colors.white : VSCodeTheme.textPrimary,
          ),
        ),
      ),
    );
  }
}
