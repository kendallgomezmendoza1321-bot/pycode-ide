import 'package:flutter/material.dart';

class VSCodeTheme {
  // Core colors matching VS Code Dark+
  static const Color bgPrimary = Color(0xFF1E1E1E);
  static const Color bgSecondary = Color(0xFF252526);
  static const Color bgTertiary = Color(0xFF2D2D2D);
  static const Color bgActive = Color(0xFF094771);
  static const Color bgHover = Color(0xFF2A2D2E);

  static const Color tabActiveBg = Color(0xFF1E1E1E);
  static const Color tabInactiveBg = Color(0xFF2D2D2D);
  static const Color activityBar = Color(0xFF333333);
  static const Color titleBar = Color(0xFF3C3C3C);
  static const Color statusBar = Color(0xFF007ACC);
  static const Color border = Color(0xFF474747);

  static const Color textPrimary = Color(0xFFD4D4D4);
  static const Color textSecondary = Color(0xFF858585);
  static const Color textMuted = Color(0xFF555555);
  static const Color accent = Color(0xFF007ACC);
  static const Color accentGreen = Color(0xFF89D185);
  static const Color accentYellow = Color(0xFFE8A838);

  // Syntax colors
  static const Color syntaxKeyword = Color(0xFF569CD6);
  static const Color syntaxFunction = Color(0xFFDCDCAA);
  static const Color syntaxString = Color(0xFFCE9178);
  static const Color syntaxNumber = Color(0xFFB5CEA8);
  static const Color syntaxComment = Color(0xFF6A9955);
  static const Color syntaxClass = Color(0xFF4EC9B0);
  static const Color syntaxVariable = Color(0xFF9CDCFE);
  static const Color syntaxPunctuation = Color(0xFFD4D4D4);

  static ThemeData darkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bgPrimary,
      colorScheme: const ColorScheme.dark(
        primary: accent,
        surface: bgSecondary,
        onSurface: textPrimary,
      ),
      fontFamily: 'monospace',
      dividerColor: border,
      iconTheme: const IconThemeData(color: textSecondary, size: 18),
    );
  }
}
