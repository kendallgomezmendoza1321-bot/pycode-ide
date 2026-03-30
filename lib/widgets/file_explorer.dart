import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../theme/vscode_theme.dart';
import '../providers/editor_providers.dart';

class FileExplorer extends ConsumerWidget {
  const FileExplorer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final files = ref.watch(filesProvider);
    final activeTab = ref.watch(activeTabProvider);

    return Container(
      color: VSCodeTheme.bgSecondary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 8, 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'EXPLORADOR',
                  style: TextStyle(
                    color: VSCodeTheme.textSecondary,
                    fontSize: 10,
                    fontFamily: 'sans-serif',
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8,
                  ),
                ),
                GestureDetector(
                  onTap: () => _newFileDialog(context, ref),
                  child: const Icon(Icons.add, size: 14, color: VSCodeTheme.textSecondary),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            child: Row(
              children: [
                const Icon(Icons.folder_open_rounded, size: 14, color: VSCodeTheme.accentYellow),
                const SizedBox(width: 4),
                const Text(
                  'PYCODE',
                  style: TextStyle(
                    color: VSCodeTheme.textPrimary,
                    fontSize: 11,
                    fontFamily: 'sans-serif',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: files.length,
              itemBuilder: (context, i) {
                final isSelected = i == activeTab;
                return GestureDetector(
                  onTap: () => ref.read(activeTabProvider.notifier).state = i,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    color: isSelected ? VSCodeTheme.bgActive : Colors.transparent,
                    child: Row(
                      children: [
                        const Text('🐍', style: TextStyle(fontSize: 11)),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            files[i].name,
                            style: TextStyle(
                              color: isSelected ? Colors.white : VSCodeTheme.textPrimary,
                              fontSize: 12,
                              fontFamily: 'sans-serif',
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (files[i].isModified)
                          Container(
                            width: 6, height: 6,
                            decoration: const BoxDecoration(
                              color: VSCodeTheme.accentYellow,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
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
            labelText: 'Nombre',
            labelStyle: TextStyle(color: VSCodeTheme.textSecondary),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          TextButton(
            onPressed: () {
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
