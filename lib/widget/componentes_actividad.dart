import 'dart:async';

import 'package:flutter/material.dart';

import '../models/personaje_jurasico.dart';
import '../services/servicio_audio.dart';
import '../state/control_actividad.dart';
import '../theme/tema_jurasico.dart';

/// Piezas sin posición fija. El juego decide cuáles mostrar y dónde colocarlas.
class ComponentesActividad {
  const ComponentesActividad({
    required this.control,
    required this.audio,
    required this.guia,
    required this.consignaEscrita,
    required this.pistaEscrita,
    required this.mensaje,
    required this.pistaGrabada,
    required this.consignaIniciada,
    required this.consignaConAudio,
    this.arte,
  });

  final ControlActividad control;
  final ServicioAudio audio;
  final SpriteGuia guia;
  final String consignaEscrita;
  final String? pistaEscrita;
  final String? mensaje;
  final bool pistaGrabada;
  final bool consignaIniciada;
  final bool consignaConAudio;
  final TemaJurasico? arte;

  Widget sprite({double ancho = 96, double alto = 110, SpriteGuia? personaje}) {
    final elegido = personaje ?? guia;
    return SizedBox(
      width: ancho,
      height: alto,
      child: ValueListenableBuilder<bool>(
        valueListenable: audio.hablando,
        builder: (context, hablando, _) =>
            _RetratoGuia(guia: elegido, hablando: hablando),
      ),
    );
  }

  Widget consigna({TextStyle? estilo}) =>
      Text(consignaEscrita, style: estilo, textAlign: TextAlign.center);

  /// La visibilidad la decide el tablero. El texto de la pista se conserva.
  Widget pista({TextStyle? estilo, bool visible = true, bool animar = false}) =>
      _textoDeAyuda(visible ? pistaEscrita : null, estilo, animar);

  Widget respuesta({
    TextStyle? estilo,
    bool visible = true,
    bool animar = false,
  }) => _textoDeAyuda(visible ? mensaje : null, estilo, animar);

  Widget _textoDeAyuda(String? texto, TextStyle? estilo, bool animar) {
    final contenido = texto == null
        ? const SizedBox.shrink()
        : Semantics(
            key: ValueKey(texto),
            liveRegion: true,
            child: Text(texto, style: estilo),
          );
    if (!animar) return contenido;

    const duracion = Duration(milliseconds: 180);
    return AnimatedSize(
      duration: duracion,
      child: AnimatedSwitcher(duration: duracion, child: contenido),
    );
  }

  Widget botonAudio({double tamano = 48}) {
    return _boton(
      nombre: consignaIniciada ? 'Repetir consigna' : 'Escuchar consigna',
      archivo: consignaIniciada ? 'reiniciar' : 'escuchar',
      icono: Icons.volume_up_outlined,
      tamano: tamano,
      pulsar: control.jugando && !audio.silenciado && consignaConAudio
          ? control.escucharConsigna
          : null,
    );
  }

  Widget botonPista({double tamano = 48}) {
    final escuchar = pistaEscrita != null && pistaGrabada;
    return _boton(
      nombre: escuchar ? 'Escuchar pista' : 'Ver pista',
      archivo: escuchar ? 'escuchar' : 'pista',
      icono: escuchar ? Icons.volume_up_outlined : Icons.lightbulb_outline,
      tamano: tamano,
      pulsar: control.jugando ? () => control.pista() : null,
    );
  }

  Widget botonContinuar({double tamano = 48}) {
    return _boton(
      nombre: 'Continuar',
      archivo: 'continuar',
      icono: Icons.arrow_forward,
      tamano: tamano,
      pulsar: control.ronda.completada ? control.continuar : null,
    );
  }

  Widget _boton({
    required String nombre,
    required String archivo,
    required IconData icono,
    required double tamano,
    required VoidCallback? pulsar,
  }) {
    return SizedBox.square(
      dimension: tamano,
      child: IconButton(
        tooltip: nombre,
        onPressed: pulsar,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
        icon: Opacity(
          opacity: pulsar == null ? 0.55 : 1,
          child:
              arte?.imagen(
                'ui/buttons/boton_$archivo.png',
                ancho: tamano,
                alto: tamano,
              ) ??
              Icon(icono, size: tamano * 0.55),
        ),
      ),
    );
  }
}

class _RetratoGuia extends StatefulWidget {
  const _RetratoGuia({required this.guia, required this.hablando});

  final SpriteGuia guia;
  final bool hablando;

  @override
  State<_RetratoGuia> createState() => _RetratoGuiaState();
}

class _RetratoGuiaState extends State<_RetratoGuia> {
  Timer? _gesto;
  bool _bocaAbierta = false;

  @override
  void initState() {
    super.initState();
    _actualizarGesto();
  }

  @override
  void didUpdateWidget(_RetratoGuia anterior) {
    super.didUpdateWidget(anterior);
    if (anterior.hablando != widget.hablando) _actualizarGesto();
  }

  void _actualizarGesto() {
    _gesto?.cancel();
    _bocaAbierta = widget.hablando;
    if (!widget.hablando) return;
    _gesto = Timer.periodic(const Duration(milliseconds: 150), (_) {
      setState(() => _bocaAbierta = !_bocaAbierta);
    });
  }

  @override
  void dispose() {
    _gesto?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final guia = widget.guia;
    return Image.asset(
      _bocaAbierta ? guia.hablando : guia.normal,
      package: guia.paquete,
      fit: BoxFit.contain,
      gaplessPlayback: true,
      excludeFromSemantics: true,
    );
  }
}
