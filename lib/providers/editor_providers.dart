import 'package:flutter_riverpod/flutter_riverpod.dart';

// ── File model ──────────────────────────────────────────────
class CodeFile {
  final String name;
  String content;
  bool isModified;

  CodeFile({required this.name, required this.content, this.isModified = false});
}

// ── Files provider ───────────────────────────────────────────
class FilesNotifier extends StateNotifier<List<CodeFile>> {
  FilesNotifier()
      : super([
          CodeFile(
            name: 'main.py',
            content: '''# PyCode IDE – Python para móvil
import math
from datetime import datetime

def fibonacci(n):
    """Genera la secuencia de Fibonacci"""
    seq = [0, 1]
    for i in range(2, n):
        seq.append(seq[-1] + seq[-2])
    return seq

def main():
    now = datetime.now()
    print(f"Hola desde PyCode IDE!")
    print(f"Fecha: {now.strftime('%Y-%m-%d %H:%M')}")

    fibs = fibonacci(10)
    print(f"Fibonacci: {fibs}")
    print(f"Pi ≈ {math.pi:.4f}")

if __name__ == "__main__":
    main()
''',
          ),
          CodeFile(
            name: 'utils.py',
            content: '''def saludar(nombre: str) -> str:
    """Retorna un saludo personalizado"""
    return f"Hola, {nombre}!"

def es_primo(n: int) -> bool:
    """Verifica si un número es primo"""
    if n < 2:
        return False
    for i in range(2, int(n**0.5) + 1):
        if n % i == 0:
            return False
    return True
''',
          ),
          CodeFile(
            name: 'models.py',
            content: '''from dataclasses import dataclass
from typing import Optional

@dataclass
class Usuario:
    nombre: str
    edad: int
    email: Optional[str] = None

    def __str__(self) -> str:
        return f"Usuario({self.nombre}, {self.edad})"
''',
          ),
        ]);

  void updateContent(int index, String content) {
    final updated = [...state];
    updated[index] = CodeFile(
      name: updated[index].name,
      content: content,
      isModified: true,
    );
    state = updated;
  }

  void addFile(String name) {
    state = [...state, CodeFile(name: name, content: '# $name\n')];
  }

  void saveFile(int index) {
    final updated = [...state];
    updated[index] = CodeFile(
      name: updated[index].name,
      content: updated[index].content,
      isModified: false,
    );
    state = updated;
  }
}

final filesProvider = StateNotifierProvider<FilesNotifier, List<CodeFile>>(
  (ref) => FilesNotifier(),
);

// ── Active tab provider ───────────────────────────────────────
final activeTabProvider = StateProvider<int>((ref) => 0);

// ── Terminal output provider ─────────────────────────────────
class TerminalLine {
  final String text;
  final TerminalLineType type;
  TerminalLine(this.text, this.type);
}

enum TerminalLineType { command, output, error, success }

class TerminalNotifier extends StateNotifier<List<TerminalLine>> {
  TerminalNotifier() : super([]);

  void addLine(String text, TerminalLineType type) {
    state = [...state, TerminalLine(text, type)];
  }

  void clear() => state = [];

  void runCode(String code) {
    addLine('\$ python main.py', TerminalLineType.command);

    // Simulate execution output
    final lines = code.split('\n');
    bool hasPrint = false;

    for (final line in lines) {
      final trimmed = line.trim();
      if (trimmed.startsWith('print(')) {
        hasPrint = true;
        String content = trimmed.substring(6, trimmed.length - 1);
        content = content.replaceAll('"', '').replaceAll("'", '');
        if (content.startsWith('f"') || content.startsWith("f'")) {
          content = content.substring(2, content.length - 1);
        }
        content = content
            .replaceAll('{math.pi:.4f}', '3.1416')
            .replaceAll('{fibs}', '[0, 1, 1, 2, 3, 5, 8, 13, 21, 34]')
            .replaceAll(r'{now.strftime("%Y-%m-%d %H:%M")}', DateTime.now().toString().substring(0, 16));
        addLine(content, TerminalLineType.output);
      }
    }

    if (!hasPrint) {
      addLine('(sin salida)', TerminalLineType.output);
    }

    addLine('', TerminalLineType.output);
    addLine('Process finished with exit code 0', TerminalLineType.success);
  }
}

final terminalProvider =
    StateNotifierProvider<TerminalNotifier, List<TerminalLine>>(
  (ref) => TerminalNotifier(),
);

// ── UI state providers ────────────────────────────────────────
final sidebarOpenProvider = StateProvider<bool>((ref) => false);
final terminalOpenProvider = StateProvider<bool>((ref) => false);
final currentLineProvider = StateProvider<int>((ref) => 1);
final currentColProvider = StateProvider<int>((ref) => 1);
