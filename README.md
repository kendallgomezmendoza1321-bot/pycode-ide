# PyCode IDE 🐍

Un IDE de Python para móvil con diseño inspirado en Visual Studio Code.

## Características

- ✅ Editor de código con números de línea
- ✅ Syntax highlighting para Python
- ✅ Terminal integrada con simulación de ejecución
- ✅ Explorador de archivos
- ✅ Teclado especial con caracteres Python
- ✅ Múltiples archivos con tabs
- ✅ Tema oscuro VS Code Dark+
- ✅ Barra de estado (línea actual, rama git, Python version)

---

## Cómo obtener el APK (GitHub Actions)

### Paso 1 — Sube el proyecto a GitHub

```bash
# Instala git si no lo tienes
git init
git add .
git commit -m "feat: PyCode IDE inicial"

# Crea un repositorio en github.com, luego:
git remote add origin https://github.com/TU_USUARIO/pycode-ide.git
git push -u origin main
```

### Paso 2 — GitHub compila automáticamente

1. Ve a tu repositorio en **github.com**
2. Haz clic en la pestaña **Actions**
3. Verás el workflow **"Build PyCode APK"** ejecutándose
4. Espera ~5-8 minutos a que termine

### Paso 3 — Descarga el APK

1. Haz clic en el build completado (✅ verde)
2. Baja hasta la sección **Artifacts**
3. Descarga **PyCode-APK**
4. Descomprime el ZIP → encontrarás el `.apk`

### Paso 4 — Instala en tu Android

1. Transfiere el APK a tu teléfono (cable USB, WhatsApp, email, etc.)
2. En tu Android: **Ajustes → Seguridad → Instalar apps desconocidas → Activar**
3. Abre el archivo APK e instala

---

## Compilar localmente (opcional)

Si tienes Flutter instalado:

```bash
# Instalar dependencias
flutter pub get

# Compilar APK debug (para pruebas rápidas)
flutter build apk --debug

# Compilar APK release (para distribución)
flutter build apk --release

# El APK queda en:
# build/app/outputs/flutter-apk/app-release.apk
```

### Requisitos para compilar localmente:
- Flutter SDK 3.19+
- Android SDK (con Android Studio o sdkmanager)
- Java 17
- ~8GB de espacio en disco

---

## Estructura del proyecto

```
pycode_ide/
├── lib/
│   ├── main.dart                    # Entrada principal
│   ├── theme/
│   │   └── vscode_theme.dart        # Colores VS Code
│   ├── providers/
│   │   └── editor_providers.dart    # Estado global (Riverpod)
│   ├── screens/
│   │   └── editor_screen.dart       # Pantalla principal
│   └── widgets/
│       ├── activity_bar.dart        # Barra de iconos izquierda
│       ├── tab_bar_widget.dart      # Tabs de archivos
│       ├── code_editor_widget.dart  # Editor con números de línea
│       ├── file_explorer.dart       # Explorador de archivos
│       ├── terminal_panel.dart      # Terminal integrada
│       ├── special_keyboard.dart    # Teclado Python
│       ├── status_bar_widget.dart   # Barra de estado inferior
│       └── top_title_bar.dart       # Barra superior + botón Run
├── android/
│   └── app/src/main/
│       └── AndroidManifest.xml
├── .github/
│   └── workflows/
│       └── build_apk.yml            # ← GitHub Actions (compila el APK)
└── pubspec.yaml                     # Dependencias Flutter
```

---

## Próximas mejoras

- [ ] Ejecución real de Python (via servidor o Pyodide)
- [ ] Autocompletado inteligente
- [ ] Soporte iOS
- [ ] Temas de colores adicionales
- [ ] Git integrado
- [ ] Exportar/compartir código
