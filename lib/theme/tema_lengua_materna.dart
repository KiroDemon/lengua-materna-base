import 'package:flutter/material.dart';

/// Colores compartidos. Cada juego puede cambiar los que necesite.
ThemeData temaLenguaMaterna({
  Color principal = const Color(0xFF21684F),
  Color secundario = const Color(0xFF873F2C),
  Color fondo = const Color(0xFFF9F7EF),
  String? fuente,
}) {
  return ThemeData(
    fontFamily: fuente,
    colorScheme: ColorScheme.fromSeed(
      seedColor: principal,
      secondary: secundario,
      surface: fondo,
    ),
  );
}
