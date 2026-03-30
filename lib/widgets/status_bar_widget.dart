import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../theme/vscode_theme.dart';
import '../providers/editor_providers.dart';

class StatusBarWidget extends ConsumerWidget {
  const StatusBarWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLine = ref.watch(currentLineProvider);

    return Container(
      height: 22,
      color: VSCodeTheme.statusBar,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          const Icon(Icons.call_split_rounded, size: 12, color: Colors.white),
          const SizedBox(width: 4),
          const Text('main', style: TextStyle(color: Colors.white, fontSize: 11, fontFamily: 'sans-serif')),
          const SizedBox(width: 12),
          const Icon(Icons.warning_amber_rounded, size: 12, color: Colors.white),
          const SizedBox(width: 2),
          const Text('0', style: TextStyle(color: Colors.white, fontSize: 11, fontFamily: 'sans-serif')),
          const SizedBox(width: 8),
          const Icon(Icons.error_outline_rounded, size: 12, color: Colors.white),
          const SizedBox(width: 2),
          const Text('0', style: TextStyle(color: Colors.white, fontSize: 11, fontFamily: 'sans-serif')),
          const Spacer(),
          Text(
            'Ln $currentLine',
            style: const TextStyle(color: Colors.white, fontSize: 11, fontFamily: 'sans-serif'),
          ),
          const SizedBox(width: 10),
          const Text('Python 3.11', style: TextStyle(color: Colors.white, fontSize: 11, fontFamily: 'sans-serif')),
          const SizedBox(width: 10),
          const Text('UTF-8', style: TextStyle(color: Colors.white, fontSize: 11, fontFamily: 'sans-serif')),
        ],
      ),
    );
  }
}
