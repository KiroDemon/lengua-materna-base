import 'package:flutter/material.dart';

import 'colores_taller.dart';

/// Recursos de la pantalla jurásica. Indica el paquete al usarla desde otro juego.
class TemaJurasico {
  const TemaJurasico({this.paquete});

  final String? paquete;

  static const crema = ColoresTaller.crema;
  static const tinta = ColoresTaller.tinta;

  String get fuente =>
      paquete == null ? 'DynaPuff' : 'packages/$paquete/DynaPuff';

  AssetImage recurso(String archivo) =>
      AssetImage('assets/images/$archivo', package: paquete);

  Widget imagen(
    String archivo, {
    double? ancho,
    double? alto,
    BoxFit ajuste = BoxFit.contain,
  }) {
    return Image(
      image: recurso(archivo),
      width: ancho,
      height: alto,
      fit: ajuste,
      excludeFromSemantics: true,
    );
  }

  Widget fondo(Widget contenido) {
    return Stack(
      fit: StackFit.expand,
      children: [
        imagen('background/fondo_jurasico.png', ajuste: BoxFit.cover),
        contenido,
      ],
    );
  }
}
