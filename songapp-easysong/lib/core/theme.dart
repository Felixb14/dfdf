import 'package:flutter/material.dart';

/// Tema Material 3 de la app.
/// En el examen puedes reemplazar los esquemas por el export de
/// Material Theme Builder (como en easysong); aqui se generan desde un color semilla.
class MaterialTheme {
  static const Color seedColor = Color(0xFF673AB7);

  const MaterialTheme();

  static ColorScheme lightScheme() {
    return ColorScheme.fromSeed(seedColor: seedColor);
  }

  static ColorScheme darkScheme() {
    return ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.dark,
    );
  }

  ThemeData light() => theme(lightScheme());

  ThemeData dark() => theme(darkScheme());

  ThemeData theme(ColorScheme colorScheme) => ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: colorScheme.surface,
    canvasColor: colorScheme.surface,
  );
}
