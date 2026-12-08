import 'package:flutter/material.dart';

import '../models/dialogos_guia.dart';
import '../models/personaje_jurasico.dart';
import '../models/reto.dart';
import '../screens/pantalla_actividad.dart';
import '../services/servicio_audio.dart';
import '../state/ronda.dart';
import '../theme/tema_jurasico.dart';

/// Entrada de menú al taller con el guía y sus diálogos ya conectados.
class BotonTallerJurasico extends StatelessWidget {
  const BotonTallerJurasico({
    super.key,
    required this.reto,
    required this.personaje,
    required this.construirActividad,
    this.arte = const TemaJurasico(paquete: 'lengua_materna_base'),
    this.servicioAudio,
    this.alCerrar,
    this.etiqueta = 'Abrir el Taller de Letras Jurásico',
    this.estilo,
    this.reproducirConsignaAlEntrar = true,
  });

  final Reto reto;
  final PersonajeJurasico personaje;
  final ConstructorActividad construirActividad;
  final TemaJurasico arte;
  final ServicioAudio? servicioAudio;
  final ValueChanged<Ronda?>? alCerrar;
  final String etiqueta;
  final ButtonStyle? estilo;
  final bool reproducirConsignaAlEntrar;

  Future<void> _abrir(BuildContext context) async {
    final ronda = await Navigator.of(context).push<Ronda>(
      MaterialPageRoute(
        builder: (_) => PantallaActividad.modular(
          reto: reto,
          guia: personaje.sprite(paquete: arte.paquete),
          dialogosGuia: personaje.dialogos(paquete: arte.paquete),
          temaJurasico: arte,
          servicioAudio: servicioAudio,
          reproducirConsignaAlEntrar: reproducirConsignaAlEntrar,
          construirActividad: construirActividad,
        ),
      ),
    );
    if (context.mounted) alCerrar?.call(ronda);
  }

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: () => _abrir(context),
      style: estilo,
      icon: arte.imagen('ui/buttons/boton_reanudar.png', ancho: 28, alto: 28),
      label: Text(etiqueta, textAlign: TextAlign.center),
    );
  }
}

class LogoTallerJurasico extends StatelessWidget {
  const LogoTallerJurasico({
    super.key,
    this.arte = const TemaJurasico(paquete: 'lengua_materna_base'),
    this.ancho = 240,
  });

  final TemaJurasico arte;
  final double ancho;

  @override
  Widget build(BuildContext context) {
    return Image(
      image: arte.recurso('ui/logo_taller_jurasico.png'),
      width: ancho,
      fit: BoxFit.contain,
      semanticLabel: 'El Taller de Letras Jurásico',
    );
  }
}
