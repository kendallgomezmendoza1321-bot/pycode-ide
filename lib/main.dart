import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screens/editor_screen.dart';
import 'theme/vscode_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: VSCodeTheme.bgPrimary,
    ),
  );
  runApp(const ProviderScope(child: PyCodeApp()));
}

class PyCodeApp extends StatelessWidget {
  const PyCodeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PyCode IDE',
      debugShowCheckedModeBanner: false,
      theme: VSCodeTheme.darkTheme(),
      home: const EditorScreen(),
    );
  }
}
