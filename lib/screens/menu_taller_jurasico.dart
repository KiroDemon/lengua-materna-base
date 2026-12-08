import 'package:flutter/material.dart';

import '../theme/tema_jurasico.dart';
import '../widget/boton_taller_jurasico.dart';

/// Menú compartido. Cada entrada ya lleva el personaje elegido por su equipo.
class MenuTallerJurasico extends StatelessWidget {
  const MenuTallerJurasico({
    super.key,
    required this.juegos,
    this.arte = const TemaJurasico(paquete: 'lengua_materna_base'),
  });

  final List<BotonTallerJurasico> juegos;
  final TemaJurasico arte;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: arte.fondo(
        SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 320),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    LogoTallerJurasico(arte: arte, ancho: 280),
                    const SizedBox(height: 24),
                    for (final juego in juegos)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: juego,
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
