import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../theme/vscode_theme.dart';
import '../providers/editor_providers.dart';
import '../widgets/activity_bar.dart';
import '../widgets/tab_bar_widget.dart';
import '../widgets/code_editor_widget.dart';
import '../widgets/file_explorer.dart';
import '../widgets/terminal_panel.dart';
import '../widgets/special_keyboard.dart';
import '../widgets/status_bar_widget.dart';
import '../widgets/top_title_bar.dart';

class EditorScreen extends ConsumerWidget {
  const EditorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sidebarOpen = ref.watch(sidebarOpenProvider);
    final terminalOpen = ref.watch(terminalOpenProvider);

    return Scaffold(
      backgroundColor: VSCodeTheme.bgPrimary,
      body: SafeArea(
        child: Column(
          children: [
            // Top title bar with run button
            const TopTitleBar(),

            // Tab bar
            const TabBarWidget(),

            // Main content area
            Expanded(
              child: Row(
                children: [
                  // Activity bar (left icons)
                  const ActivityBarWidget(),

                  // File explorer sidebar
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: sidebarOpen ? 160 : 0,
                    child: sidebarOpen ? const FileExplorer() : const SizedBox(),
                  ),

                  // Code editor + terminal
                  Expanded(
                    child: Column(
                      children: [
                        // Code editor
                        const Expanded(child: CodeEditorWidget()),

                        // Terminal panel
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          height: terminalOpen ? 200 : 0,
                          child: terminalOpen
                              ? const TerminalPanel()
                              : const SizedBox(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Special Python keyboard row
            const SpecialKeyboard(),

            // Bottom status bar
            const StatusBarWidget(),
          ],
        ),
      ),
    );
  }
}
