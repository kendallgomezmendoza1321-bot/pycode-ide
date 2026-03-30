import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../theme/vscode_theme.dart';
import '../providers/editor_providers.dart';

class TopTitleBar extends ConsumerWidget {
  const TopTitleBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final files = ref.watch(filesProvider);
    final activeTab = ref.watch(activeTabProvider);

    return Container(
      height: 36,
      color: VSCodeTheme.titleBar,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          const Icon(Icons.terminal_rounded, size: 16, color: VSCodeTheme.accent),
          const SizedBox(width: 6),
          const Text(
            'PyCode IDE',
            style: TextStyle(
              color: VSCodeTheme.textPrimary,
              fontSize: 13,
              fontFamily: 'sans-serif',
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          // Run button
          GestureDetector(
            onTap: () {
              ref.read(terminalOpenProvider.notifier).state = true;
              final code = files[activeTab].content;
              ref.read(terminalProvider.notifier).clear();
              ref.read(terminalProvider.notifier).runCode(code);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: VSCodeTheme.accent,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.play_arrow_rounded, size: 14, color: Colors.white),
                  SizedBox(width: 4),
                  Text(
                    'Ejecutar',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontFamily: 'sans-serif',
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 6),
          // More options
          GestureDetector(
            onTap: () => _showMenu(context, ref),
            child: const Icon(Icons.more_vert, size: 18, color: VSCodeTheme.textSecondary),
          ),
        ],
      ),
    );
  }

  void _showMenu(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: VSCodeTheme.bgSecondary,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 8),
          Container(width: 36, height: 4, decoration: BoxDecoration(color: VSCodeTheme.textMuted, borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 8),
          _menuItem(Icons.add, 'Nuevo archivo', () {
            Navigator.pop(context);
            _newFileDialog(context, ref);
          }),
          _menuItem(Icons.terminal_rounded, 'Toggle terminal', () {
            Navigator.pop(context);
            ref.read(terminalOpenProvider.notifier).update((s) => !s);
          }),
          _menuItem(Icons.save_rounded, 'Guardar', () {
            Navigator.pop(context);
            final tab = ref.read(activeTabProvider);
            ref.read(filesProvider.notifier).saveFile(tab);
          }),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _menuItem(IconData icon, String label, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: VSCodeTheme.textSecondary, size: 18),
      title: Text(label, style: const TextStyle(color: VSCodeTheme.textPrimary, fontSize: 14, fontFamily: 'sans-serif')),
      onTap: onTap,
    );
  }

  void _newFileDialog(BuildContext context, WidgetRef ref) {
    final ctrl = TextEditingController(text: 'nuevo.py');
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: VSCodeTheme.bgSecondary,
        title: const Text('Nuevo archivo', style: TextStyle(color: VSCodeTheme.textPrimary, fontFamily: 'sans-serif')),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          style: const TextStyle(color: VSCodeTheme.textPrimary),
          decoration: const InputDecoration(
            labelText: 'Nombre del archivo',
            labelStyle: TextStyle(color: VSCodeTheme.textSecondary),
          ),
        ),
        actions: [
          TextButton(onTap: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          TextButton(
            onTap: () {
              ref.read(filesProvider.notifier).addFile(ctrl.text);
              Navigator.pop(ctx);
            },
            child: const Text('Crear', style: TextStyle(color: VSCodeTheme.accent)),
          ),
        ],
      ),
    );
  }
}

extension on TextButton {
  void onTap(void Function() param0) {}
}
