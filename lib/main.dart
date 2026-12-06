import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lengua_materna_base/lengua_materna_base.dart';

import 'screens/inicio_ejemplo.dart';

void main() => runApp(const EjemploLenguaMaterna());

class EjemploLenguaMaterna extends StatefulWidget {
  const EjemploLenguaMaterna({super.key});

  @override
  State<EjemploLenguaMaterna> createState() => _EjemploLenguaMaternaState();
}

class _EjemploLenguaMaternaState extends State<EjemploLenguaMaterna> {
  final _audio = ServicioAudio();

  @override
  void dispose() {
    unawaited(_audio.cerrar().catchError((Object _) {}));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const arte = TemaJurasico();
    return MaterialApp(
      title: 'El Taller de Letras Jurásico',
      debugShowCheckedModeBanner: false,
      theme: temaLenguaMaterna(fuente: arte.fuente, fondo: TemaJurasico.crema),
      home: InicioEjemplo(arte: arte, audio: _audio),
    );
  }
}
