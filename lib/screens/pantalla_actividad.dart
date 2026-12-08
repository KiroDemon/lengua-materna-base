import 'dart:async';

import 'package:flutter/material.dart';

import '../models/dialogos_guia.dart';
import '../models/personaje_jurasico.dart';
import '../models/reto.dart';
import '../services/servicio_audio.dart';
import '../state/control_actividad.dart';
import '../state/ronda.dart';
import '../theme/tema_jurasico.dart';
import '../widget/componentes_actividad.dart';

typedef ConstructorJuego =
    Widget Function(
      BuildContext context,
      ValueChanged<ResultadoIntento> informarIntento,
      bool jugando,
    );

typedef ConstructorActividad =
    Widget Function(
      BuildContext context,
      ControlActividad actividad,
      ComponentesActividad piezas,
    );

/// Encabezado común para los juegos, con una actividad lista o un cuerpo modular.
class PantallaActividad extends StatefulWidget {
  const PantallaActividad({
    super.key,
    required this.reto,
    required ConstructorJuego this.construirJuego,
    this.dinosaurio,
    this.temaJurasico,
    this.servicioAudio,
    this.dialogosGuia,
    this.reproducirConsignaAlEntrar = true,
  }) : construirActividad = null,
       guia = null;

  const PantallaActividad.modular({
    super.key,
    required this.reto,
    required ConstructorActividad this.construirActividad,
    this.guia,
    this.temaJurasico,
    this.servicioAudio,
    this.dialogosGuia,
    this.reproducirConsignaAlEntrar = true,
  }) : construirJuego = null,
       dinosaurio = null;

  final Reto reto;
  final ConstructorJuego? construirJuego;
  final ConstructorActividad? construirActividad;
  final SpriteGuia? guia;
  final Widget? dinosaurio;

  /// Vista opcional con las ilustraciones y controles de la base.
  final TemaJurasico? temaJurasico;

  /// Audio del equipo para compartir sus frases con esta actividad.
  /// El juego que lo creó debe cerrarlo cuando ya no vaya a usarlo.
  final ServicioAudio? servicioAudio;
  final DialogosGuia? dialogosGuia;

  /// Intenta reproducir la consigna cuando aparece la actividad.
  final bool reproducirConsignaAlEntrar;

  @override
  State<PantallaActividad> createState() => _PantallaActividadState();
}

class _PantallaActividadState extends State<PantallaActividad> {
  ServicioAudio? _servicioAudio;
  ServicioAudio get _audio =>
      widget.servicioAudio ?? (_servicioAudio ??= ServicioAudio());
  final _ronda = Ronda();
  bool _consignaIniciada = false;
  String? _pistaVisible;
  String? _audioPistaVisible;
  late final _control = ControlActividad(
    ronda: _ronda,
    responder: _informarIntento,
    pista: _abrirPista,
    escucharConsigna: _escuchar,
    continuar: _continuar,
  );
  bool _falloAudio = false;
  String? _mensaje;

  bool get _silenciado =>
      (widget.servicioAudio ?? _servicioAudio)?.silenciado ?? false;

  @override
  void initState() {
    super.initState();
    if (widget.reproducirConsignaAlEntrar &&
        widget.reto.audioConsigna != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _escuchar(automatica: true);
      });
    }
  }

  Future<void> _usarAudio(
    Future<void> Function() accion, {
    bool avisar = true,
  }) async {
    try {
      await accion();
      if (mounted && _falloAudio) setState(() => _falloAudio = false);
    } catch (_) {
      if (mounted && avisar && !_falloAudio) setState(() => _falloAudio = true);
    }
  }

  void _escuchar({bool automatica = false}) {
    final consigna = widget.reto.audioConsigna;
    if (_silenciado || !_ronda.enCurso || consigna == null) return;
    unawaited(
      _usarAudio(() async {
        await _audio.reproducirLinea(consigna);
        if (mounted && !_silenciado && !_consignaIniciada) {
          setState(() => _consignaIniciada = true);
        }
      }, avisar: !automatica),
    );
  }

  void _alternarSilencio() {
    final silenciar = !_silenciado;
    unawaited(_usarAudio(() => _audio.cambiarSilencio(silenciar)));
    setState(() => _falloAudio = false);
  }

  void _alternarPausa() {
    if (_ronda.pausada) {
      setState(_ronda.reanudar);
      unawaited(_usarAudio(_audio.reanudar));
    } else {
      setState(_ronda.pausar);
      unawaited(_usarAudio(_audio.pausar));
    }
  }

  void _abrirPista({String? texto, String? audio}) {
    if (!mounted || !_ronda.enCurso) return;
    final pista = texto ?? _pistaVisible ?? widget.reto.pista;
    final archivo =
        audio ??
        (texto == null
            ? (_pistaVisible == null
                  ? widget.reto.audioPista
                  : _audioPistaVisible)
            : null);
    setState(() {
      if (pista != _pistaVisible) _ronda.registrarPista();
      _pistaVisible = pista;
      _audioPistaVisible = archivo;
    });
    if (archivo != null) {
      unawaited(_usarAudio(() => _audio.reproducirLinea(archivo)));
    }
  }

  void _informarIntento(
    ResultadoIntento resultado, {
    String? mensaje,
    String? audio,
  }) {
    if (!mounted || !_ronda.registrarIntento(resultado)) return;
    final audioDelReto = switch (resultado) {
      ResultadoIntento.reintento => widget.reto.audioReintento,
      ResultadoIntento.retoCompletado => widget.reto.audioVictoria,
      ResultadoIntento.avance => null,
    };
    final dialogo = mensaje == null && audio == null && audioDelReto == null
        ? widget.dialogosGuia?.para(resultado)
        : null;
    setState(() {
      _mensaje =
          mensaje ??
          dialogo?.texto ??
          switch (resultado) {
            ResultadoIntento.reintento => '¡Puedes intentarlo otra vez!',
            ResultadoIntento.avance => '¡Muy bien! Sigue así.',
            ResultadoIntento.retoCompletado =>
              '¡Muy bien! Completaste el reto.',
          };
      if (widget.construirActividad == null &&
          resultado == ResultadoIntento.reintento &&
          _pistaVisible == null) {
        _pistaVisible = widget.reto.pista;
        _audioPistaVisible = widget.reto.audioPista;
        _ronda.registrarPista();
      }
    });
    final archivo = audio ?? audioDelReto ?? dialogo?.audio;
    final modular = widget.construirActividad != null;
    final reproducirPorDefecto = switch (resultado) {
      ResultadoIntento.reintento => _audio.reproducirReintento,
      ResultadoIntento.avance when modular => _audio.reproducirAvance,
      ResultadoIntento.retoCompletado when modular => _audio.reproducirVictoria,
      _ => _audio.reproducirAcierto,
    };
    unawaited(
      _usarAudio(
        archivo == null
            ? reproducirPorDefecto
            : () => _audio.reproducirLinea(archivo),
      ),
    );
  }

  void _continuar() {
    if (mounted &&
        _ronda.completada &&
        ModalRoute.of(context)?.isCurrent == true) {
      Navigator.of(context).pop(_ronda);
    }
  }

  Widget _contenidoModular(
    BuildContext context,
    ConstructorActividad construir,
  ) {
    final juego = construir(
      context,
      _control,
      ComponentesActividad(
        control: _control,
        audio: _audio,
        guia:
            widget.guia ??
            PersonajeJurasico.triceratops.sprite(
              paquete: widget.temaJurasico?.paquete,
            ),
        consignaEscrita: widget.reto.consigna,
        pistaEscrita: _pistaVisible,
        mensaje: _mensaje,
        consignaIniciada: _consignaIniciada,
        consignaConAudio: widget.reto.audioConsigna != null,
        pistaGrabada: _audioPistaVisible != null,
        arte: widget.temaJurasico,
      ),
    );
    if (!_ronda.pausada) return SafeArea(child: juego);
    return SafeArea(
      child: Stack(
        fit: StackFit.expand,
        children: [
          ExcludeFocus(child: ExcludeSemantics(child: juego)),
          const ModalBarrier(dismissible: false, color: Colors.black38),
          Center(
            child: FilledButton(
              onPressed: _alternarPausa,
              child: const Text('Seguir jugando'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _ronda.cerrar();
    unawaited(_servicioAudio?.cerrar().catchError((Object _) {}));
    super.dispose();
  }

  Widget _icono(String archivo, IconData alternativo, {double tamano = 32}) {
    return widget.temaJurasico?.imagen(
          'ui/buttons/boton_$archivo.png',
          ancho: tamano,
          alto: tamano,
        ) ??
        Icon(alternativo);
  }

  Widget _consigna(ThemeData tema, TemaJurasico? arte) {
    final texto = Text(
      widget.reto.consigna,
      textAlign: TextAlign.center,
      style: tema.textTheme.titleLarge?.copyWith(
        color: arte == null
            ? tema.colorScheme.onPrimaryContainer
            : TemaJurasico.tinta,
        fontFamily: arte?.fuente,
        fontWeight: FontWeight.w700,
      ),
    );
    if (arte == null) return texto;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 320, minHeight: 100),
      child: DecoratedBox(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: arte.recurso('ui/burbuja.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 22, 28, 30),
          child: Center(child: texto),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;
    final arte = widget.temaJurasico;
    final bloqueada = _ronda.pausada || _ronda.completada;
    final silenciado = _silenciado;
    final mensaje = _mensaje;
    final pista = _pistaVisible;
    final construir = widget.construirActividad;
    final contenido = construir != null
        ? _contenidoModular(context, construir)
        : SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Card(
                        color: arte == null
                            ? colores.primaryContainer
                            : TemaJurasico.crema.withAlpha(224),
                        margin: EdgeInsets.zero,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              SizedBox(
                                width: arte == null ? 80 : 110,
                                height: arte == null ? 80 : 138,
                                child:
                                    widget.dinosaurio ??
                                    arte?.imagen(
                                      'characters/dinosaurio_guia.png',
                                    ) ??
                                    const Center(
                                      child: ExcludeSemantics(
                                        child: Text(
                                          '🦕',
                                          style: TextStyle(fontSize: 56),
                                        ),
                                      ),
                                    ),
                              ),
                              const SizedBox(height: 10),
                              _consigna(tema, arte),
                              const SizedBox(height: 16),
                              FilledButton.tonalIcon(
                                onPressed:
                                    bloqueada ||
                                        silenciado ||
                                        widget.reto.audioConsigna == null
                                    ? null
                                    : _escuchar,
                                icon: _icono(
                                  _consignaIniciada ? 'reiniciar' : 'escuchar',
                                  Icons.volume_up_outlined,
                                  tamano: 29,
                                ),
                                label: Text(
                                  _consignaIniciada
                                      ? 'Repetir consigna'
                                      : 'Escuchar consigna',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (_falloAudio) ...[
                        const SizedBox(height: 12),
                        Semantics(
                          liveRegion: true,
                          child: const Text(
                            'El audio no está disponible. Puedes leer la consigna.',
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),
                      if (_ronda.pausada)
                        FilledButton.icon(
                          onPressed: _alternarPausa,
                          icon: _icono(
                            'reanudar',
                            Icons.play_arrow,
                            tamano: 29,
                          ),
                          label: const Text('Seguir jugando'),
                        ),
                      Offstage(
                        offstage: _ronda.pausada,
                        child: ExcludeFocus(
                          excluding: bloqueada,
                          child: IgnorePointer(
                            ignoring: bloqueada,
                            child: widget.construirJuego!(
                              context,
                              _informarIntento,
                              !bloqueada,
                            ),
                          ),
                        ),
                      ),
                      if (!_ronda.pausada) ...[
                        if (pista != null || mensaje != null) ...[
                          const SizedBox(height: 16),
                          Semantics(
                            liveRegion: true,
                            child: Container(
                              decoration: BoxDecoration(
                                color: colores.secondaryContainer,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (mensaje != null)
                                    Text(
                                      mensaje,
                                      style: tema.textTheme.titleMedium
                                          ?.copyWith(
                                            color: colores.onSecondaryContainer,
                                          ),
                                    ),
                                  if (pista != null && !_ronda.completada)
                                    Text(
                                      pista,
                                      style: TextStyle(
                                        color: colores.onSecondaryContainer,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 12),
                        if (_ronda.completada)
                          FilledButton.icon(
                            onPressed: _continuar,
                            icon: _icono(
                              'continuar',
                              Icons.arrow_forward,
                              tamano: 29,
                            ),
                            label: const Text('Continuar'),
                          )
                        else if (pista == null ||
                            (!silenciado && _audioPistaVisible != null))
                          Align(
                            alignment: Alignment.centerLeft,
                            child: TextButton.icon(
                              onPressed: _abrirPista,
                              icon: _icono(
                                pista != null ? 'escuchar' : 'pista',
                                pista != null
                                    ? Icons.volume_up_outlined
                                    : Icons.lightbulb_outline,
                                tamano: 29,
                              ),
                              label: Text(
                                pista != null ? 'Escuchar pista' : 'Ver pista',
                              ),
                            ),
                          ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
    final pantalla = Scaffold(
      appBar: AppBar(
        backgroundColor: arte == null ? null : TemaJurasico.crema,
        foregroundColor: arte == null ? null : TemaJurasico.tinta,
        leading: IconButton(
          tooltip: 'Salir de la actividad',
          onPressed: () => Navigator.of(context).maybePop(),
          icon: _icono('salir', Icons.arrow_back, tamano: 38),
        ),
        title: Text(widget.reto.titulo),
        actions: [
          IconButton(
            tooltip: silenciado ? 'Activar audio' : 'Silenciar audio',
            onPressed: _alternarSilencio,
            icon: _icono(
              silenciado ? 'silencio' : 'escuchar',
              silenciado ? Icons.volume_off : Icons.volume_up,
              tamano: 38,
            ),
          ),
          if (!_ronda.completada)
            IconButton(
              tooltip: _ronda.pausada
                  ? 'Reanudar actividad'
                  : 'Pausar actividad',
              onPressed: _alternarPausa,
              icon: _icono(
                _ronda.pausada ? 'reanudar' : 'pausa',
                _ronda.pausada ? Icons.play_arrow : Icons.pause,
                tamano: 38,
              ),
            ),
        ],
      ),
      body: arte?.fondo(contenido) ?? contenido,
    );
    return PopScope<Object?>(
      onPopInvokedWithResult: (salio, _) {
        if (!salio) return;
        _ronda.cerrar();
        final audio = widget.servicioAudio ?? _servicioAudio;
        unawaited(audio?.detener().catchError((Object _) {}));
      },
      child: pantalla,
    );
  }
}
