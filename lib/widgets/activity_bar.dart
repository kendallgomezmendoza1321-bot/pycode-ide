import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../theme/vscode_theme.dart';
import '../providers/editor_providers.dart';

class ActivityBarWidget extends ConsumerWidget {
  const ActivityBarWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sidebarOpen = ref.watch(sidebarOpenProvider);
    final terminalOpen = ref.watch(terminalOpenProvider);

    return Container(
      width: 40,
      color: VSCodeTheme.activityBar,
      child: Column(
        children: [
          const SizedBox(height: 8),
          _ActivityIcon(
            icon: Icons.folder_outlined,
            isActive: sidebarOpen,
            onTap: () => ref.read(sidebarOpenProvider.notifier).update((s) => !s),
          ),
          _ActivityIcon(
            icon: Icons.search_rounded,
            isActive: false,
            onTap: () {},
          ),
          _ActivityIcon(
            icon: Icons.call_split_rounded,
            isActive: false,
            onTap: () {},
          ),
          _ActivityIcon(
            icon: Icons.bug_report_outlined,
            isActive: false,
            onTap: () {},
          ),
          const Spacer(),
          _ActivityIcon(
            icon: Icons.terminal_rounded,
            isActive: terminalOpen,
            onTap: () => ref.read(terminalOpenProvider.notifier).update((s) => !s),
          ),
          _ActivityIcon(
            icon: Icons.settings_outlined,
            isActive: false,
            onTap: () {},
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _ActivityIcon extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  const _ActivityIcon({
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 44,
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(
              color: isActive ? VSCodeTheme.accent : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Icon(
          icon,
          size: 20,
          color: isActive ? VSCodeTheme.textPrimary : VSCodeTheme.textSecondary,
        ),
      ),
    );
  }
}
