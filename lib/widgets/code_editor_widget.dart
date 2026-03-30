import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_highlight/flutter_highlight.dart';
import 'package:flutter_highlight/themes/vs2015.dart';
import '../theme/vscode_theme.dart';
import '../providers/editor_providers.dart';

class CodeEditorWidget extends ConsumerStatefulWidget {
  const CodeEditorWidget({super.key});

  @override
  ConsumerState<CodeEditorWidget> createState() => _CodeEditorWidgetState();
}

class _CodeEditorWidgetState extends ConsumerState<CodeEditorWidget> {
  late TextEditingController _controller;
  late ScrollController _scrollController;
  late FocusNode _focusNode;
  int _currentLine = 1;
  int _lineCount = 1;
  int _lastActiveTab = -1;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _scrollController = ScrollController();
    _focusNode = FocusNode();
    _controller.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    final text = _controller.text;
    final lines = '\n'.allMatches(text).length + 1;
    final cursorPos = _controller.selection.baseOffset;
    int currentLine = 1;
    if (cursorPos >= 0) {
      currentLine = text.substring(0, cursorPos).split('\n').length;
    }
    if (lines != _lineCount || currentLine != _currentLine) {
      setState(() {
        _lineCount = lines;
        _currentLine = currentLine;
      });
    }
    ref.read(currentLineProvider.notifier).state = currentLine;

    // Save to provider
    final tab = ref.read(activeTabProvider);
    ref.read(filesProvider.notifier).updateContent(tab, text);
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final files = ref.watch(filesProvider);
    final activeTab = ref.watch(activeTabProvider);

    // Sync content when tab changes
    if (activeTab != _lastActiveTab && activeTab < files.length) {
      _lastActiveTab = activeTab;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _controller.text = files[activeTab].content;
        _controller.selection = TextSelection.collapsed(
          offset: _controller.text.length,
        );
      });
    }

    return Container(
      color: VSCodeTheme.bgPrimary,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Line numbers
          _LineNumbers(
            lineCount: _lineCount,
            currentLine: _currentLine,
            scrollController: _scrollController,
          ),
          // Divider
          Container(width: 1, color: VSCodeTheme.border.withOpacity(0.3)),
          // Text editor
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                maxLines: null,
                expands: false,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 13,
                  color: VSCodeTheme.textPrimary,
                  height: 1.6,
                  letterSpacing: 0,
                ),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  isDense: true,
                ),
                cursorColor: VSCodeTheme.textPrimary,
                cursorWidth: 2,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.newline,
                autocorrect: false,
                enableSuggestions: false,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LineNumbers extends StatelessWidget {
  final int lineCount;
  final int currentLine;
  final ScrollController scrollController;

  const _LineNumbers({
    required this.lineCount,
    required this.currentLine,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      color: VSCodeTheme.bgPrimary,
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(lineCount, (i) {
          final ln = i + 1;
          final isActive = ln == currentLine;
          return SizedBox(
            height: 20.8,
            child: Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Text(
                '$ln',
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                  color: isActive ? VSCodeTheme.textPrimary : VSCodeTheme.textMuted,
                  height: 1.6,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
