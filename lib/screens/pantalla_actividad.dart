import 'dart:async';

import 'package:flutter/material.dart';

import '../models/reto.dart';
import '../services/servicio_audio.dart';
import '../state/ronda.dart';
import '../theme/tema_jurasico.dart';

typedef ConstructorJuego =
    Widget Function(
      BuildContext context,
      ValueChanged<ResultadoIntento> informarIntento,
      bool jugando,
    );

/// Presenta la consigna y deja que cada equipo defina qué y cómo se juega.
class PantallaActividad extends StatefulWidget {
  const PantallaActividad({
    super.key,
    required this.reto,
    required this.construirJuego,
    this.dinosaurio,
    this.temaJurasico,
    this.servicioAudio,
    this.reproducirConsignaAlEntrar = true,
  });

  final Reto reto;
  final ConstructorJuego construirJuego;
  final Widget? dinosaurio;

  /// Vista opcional con las ilustraciones y controles de la base.
  final TemaJurasico? temaJurasico;

  /// Audio del equipo para compartir sus frases con esta actividad.
  /// El juego que lo creó debe cerrarlo cuando ya no vaya a usarlo.
  final ServicioAudio? servicioAudio;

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
  bool _mostrarPista = false;
  bool _falloAudio = false;
  ResultadoIntento? _ultimoResultado;

  bool get _silenciado =>
      (widget.servicioAudio ?? _servicioAudio)?.silenciado ?? false;

  @override
  void initState() {
    super.initState();
    if (widget.reproducirConsignaAlEntrar) {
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
    if (_silenciado || _ronda.pausada || _ronda.completada) return;
    unawaited(
      _usarAudio(() async {
        await _audio.reproducirLinea(widget.reto.audioConsigna);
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

  void _abrirPista() {
    if (!_mostrarPista) {
      setState(() {
        _mostrarPista = true;
        _ronda.registrarPista();
      });
    }
    final archivo = widget.reto.audioPista;
    if (archivo != null) {
      unawaited(_usarAudio(() => _audio.reproducirLinea(archivo)));
    }
  }

  void _informarIntento(ResultadoIntento resultado) {
    if (!mounted || !_ronda.registrarIntento(resultado)) return;
    setState(() {
      _ultimoResultado = resultado;
      if (resultado == ResultadoIntento.reintento && !_mostrarPista) {
        _mostrarPista = true;
        _ronda.registrarPista();
      }
    });
    final archivo = switch (resultado) {
      ResultadoIntento.reintento => widget.reto.audioReintento,
      ResultadoIntento.retoCompletado => widget.reto.audioVictoria,
      ResultadoIntento.avance => null,
    };
    final reproducirPorDefecto = resultado == ResultadoIntento.reintento
        ? _audio.reproducirReintento
        : _audio.reproducirAcierto;
    unawaited(
      _usarAudio(
        archivo == null
            ? reproducirPorDefecto
            : () => _audio.reproducirLinea(archivo),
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
          'ui/boton_$archivo.png',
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
    final mensaje = switch (_ultimoResultado) {
      ResultadoIntento.reintento => '¡Puedes intentarlo otra vez!',
      ResultadoIntento.avance => '¡Muy bien! Sigue así.',
      ResultadoIntento.retoCompletado => '¡Muy bien! Completaste el reto.',
      null => null,
    };

    final contenido = SafeArea(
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
                              arte?.imagen('characters/dinosaurio_guia.png') ??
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
                          onPressed: bloqueada || silenciado ? null : _escuchar,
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
                    icon: _icono('reanudar', Icons.play_arrow, tamano: 29),
                    label: const Text('Seguir jugando'),
                  ),
                Offstage(
                  offstage: _ronda.pausada,
                  child: ExcludeFocus(
                    excluding: bloqueada,
                    child: IgnorePointer(
                      ignoring: bloqueada,
                      child: widget.construirJuego(
                        context,
                        _informarIntento,
                        !bloqueada,
                      ),
                    ),
                  ),
                ),
                if (!_ronda.pausada) ...[
                  if (_mostrarPista || mensaje != null) ...[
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
                                style: tema.textTheme.titleMedium?.copyWith(
                                  color: colores.onSecondaryContainer,
                                ),
                              ),
                            if (_mostrarPista && !_ronda.completada)
                              Text(
                                widget.reto.pista,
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
                      onPressed: () => Navigator.of(context).pop(_ronda),
                      icon: _icono(
                        'continuar',
                        Icons.arrow_forward,
                        tamano: 29,
                      ),
                      label: const Text('Continuar'),
                    )
                  else if (!_mostrarPista ||
                      (!silenciado && widget.reto.audioPista != null))
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: _abrirPista,
                        icon: _icono(
                          _mostrarPista ? 'escuchar' : 'pista',
                          _mostrarPista
                              ? Icons.volume_up_outlined
                              : Icons.lightbulb_outline,
                          tamano: 29,
                        ),
                        label: Text(
                          _mostrarPista ? 'Escuchar pista' : 'Ver pista',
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
        unawaited(widget.servicioAudio?.detener().catchError((Object _) {}));
      },
      child: pantalla,
    );
  }
}
