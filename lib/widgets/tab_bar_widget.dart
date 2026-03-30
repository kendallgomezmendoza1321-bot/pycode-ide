import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../theme/vscode_theme.dart';
import '../providers/editor_providers.dart';

class TabBarWidget extends ConsumerWidget {
  const TabBarWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final files = ref.watch(filesProvider);
    final activeTab = ref.watch(activeTabProvider);

    return Container(
      height: 35,
      color: VSCodeTheme.bgTertiary,
      child: Row(
        children: [
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: files.length,
              itemBuilder: (context, i) {
                final isActive = i == activeTab;
                return GestureDetector(
                  onTap: () => ref.read(activeTabProvider.notifier).state = i,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: isActive ? VSCodeTheme.tabActiveBg : VSCodeTheme.tabInactiveBg,
                      border: Border(
                        top: BorderSide(
                          color: isActive ? VSCodeTheme.accent : Colors.transparent,
                          width: 1,
                        ),
                        right: const BorderSide(color: VSCodeTheme.bgPrimary, width: 1),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('🐍', style: TextStyle(fontSize: 11)),
                        const SizedBox(width: 5),
                        Text(
                          files[i].name,
                          style: TextStyle(
                            color: isActive ? VSCodeTheme.textPrimary : VSCodeTheme.textSecondary,
                            fontSize: 12,
                            fontFamily: 'sans-serif',
                          ),
                        ),
                        const SizedBox(width: 6),
                        if (files[i].isModified)
                          Container(
                            width: 7,
                            height: 7,
                            decoration: const BoxDecoration(
                              color: VSCodeTheme.accentYellow,
                              shape: BoxShape.circle,
                            ),
                          )
                        else
                          const Icon(Icons.close, size: 12, color: VSCodeTheme.textMuted),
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
}
