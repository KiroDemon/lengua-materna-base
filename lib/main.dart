import 'package:flutter/material.dart';
import 'package:lengua_materna_base/lengua_materna_base.dart';

import 'screens/inicio_ejemplo.dart';

void main() => runApp(const EjemploLenguaMaterna());

class EjemploLenguaMaterna extends StatelessWidget {
  const EjemploLenguaMaterna({super.key});

  @override
  Widget build(BuildContext context) {
    const arte = TemaJurasico();
    return MaterialApp(
      title: 'El Taller de Letras Jurásico',
      debugShowCheckedModeBanner: false,
      theme: temaLenguaMaterna(fuente: arte.fuente, fondo: TemaJurasico.crema),
      home: const InicioEjemplo(arte: arte),
    );
  }
}
