import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../theme/vscode_theme.dart';
import '../providers/editor_providers.dart';

class TerminalPanel extends ConsumerWidget {
  const TerminalPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lines = ref.watch(terminalProvider);

    return Container(
      color: VSCodeTheme.bgSecondary,
      child: Column(
        children: [
          // Panel tab bar
          Container(
            height: 30,
            color: VSCodeTheme.bgTertiary,
            child: Row(
              children: [
                _PanelTab(label: 'Terminal', isActive: true),
                _PanelTab(label: 'Problemas', isActive: false),
                _PanelTab(label: 'Salida', isActive: false),
                const Spacer(),
                GestureDetector(
                  onTap: () => ref.read(terminalProvider.notifier).clear(),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(Icons.delete_outline_rounded, size: 14, color: VSCodeTheme.textSecondary),
                  ),
                ),
                GestureDetector(
                  onTap: () => ref.read(terminalOpenProvider.notifier).state = false,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(Icons.close, size: 14, color: VSCodeTheme.textSecondary),
                  ),
                ),
              ],
            ),
          ),
          // Terminal output
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: lines.length,
              itemBuilder: (context, i) {
                final line = lines[i];
                Color color;
                switch (line.type) {
                  case TerminalLineType.command:
                    color = const Color(0xFF00FF00);
                    break;
                  case TerminalLineType.error:
                    color = const Color(0xFFF48771);
                    break;
                  case TerminalLineType.success:
                    color = VSCodeTheme.accentGreen;
                    break;
                  default:
                    color = VSCodeTheme.textPrimary;
                }
                return Text(
                  line.text,
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 12,
                    color: color,
                    height: 1.6,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PanelTab extends StatelessWidget {
  final String label;
  final bool isActive;

  const _PanelTab({required this.label, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isActive ? VSCodeTheme.accent : Colors.transparent,
            width: 1,
          ),
        ),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? VSCodeTheme.textPrimary : VSCodeTheme.textSecondary,
            fontSize: 11,
            fontFamily: 'sans-serif',
          ),
        ),
      ),
    );
  }
}
