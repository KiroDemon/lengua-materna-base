import 'package:flutter/material.dart';

import 'colores_taller.dart';

/// Colores compartidos. Cada juego puede cambiar los que necesite.
ThemeData temaLenguaMaterna({
  Color principal = ColoresTaller.principal,
  Color secundario = ColoresTaller.secundario,
  Color fondo = ColoresTaller.fondo,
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
