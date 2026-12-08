import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lengua_materna_base/lengua_materna_base.dart';

const _retoSilabas = Reto(
  titulo: 'Dino Sílabas',
  consigna: 'Encuentra la palabra y tócala una vez por cada sílaba.',
  audioConsigna: 'assets/audio/indicaciones/dinosilabas_ronda_1.mp3',
  pista: 'Di la palabra despacio y escucha cuántos golpes de voz tiene.',
  audioPista: 'assets/audio/pistas/dinosilabas_di_la_palabra.mp3',
  audioReintento: 'assets/audio/reintentos/dinosilabas_no_pasa_nada.mp3',
  audioVictoria: 'assets/audio/victorias/dinosilabas_lo_lograste.mp3',
);

/// Botón que se agrega al menú común de El Taller de Letras Jurásico.
const botonEquipoSilabas = BotonTallerJurasico(
  etiqueta: 'Dino Sílabas',
  arte: TemaJurasico(),
  personaje: PersonajeJurasico.espinosaurio,
  reto: _retoSilabas,
  reproducirConsignaAlEntrar: false,
  construirActividad: construirEquipoSilabas,
);

Widget construirEquipoSilabas(
  BuildContext context,
  ControlActividad actividad,
  ComponentesActividad piezas,
) => _JuegoSilabas(actividad: actividad, piezas: piezas);

enum _FaseSilabas { elegir, contar, victoria }

@immutable
class _PalabraSilabas {
  const _PalabraSilabas({
    required this.id,
    required this.palabra,
    required this.separacion,
    required this.emoji,
    this.imagenSeleccion,
    this.imagenConteo,
  });

  final String id;
  final String palabra;
  final String separacion;
  final String emoji;
  final String? imagenSeleccion;
  final String? imagenConteo;

  int get cantidad => separacion.split(' · ').length;

  String get audio => 'assets/audio/indicaciones/dinosilabas_palabra_$id.mp3';
}

@immutable
class _AdivinanzaSilabas {
  const _AdivinanzaSilabas(this.pista, this.respuesta, this.audio);

  final String pista;
  final _PalabraSilabas respuesta;
  final String audio;
}

const _palabrasDosSilabas = <_PalabraSilabas>[
  _PalabraSilabas(
    id: 'casa',
    palabra: 'CASA',
    separacion: 'CA · SA',
    emoji: '🏠',
    imagenSeleccion: 'assets/images/items/seleccion/r1_casa.png',
    imagenConteo: 'assets/images/items/seleccion/r1_casa.png',
  ),
  _PalabraSilabas(
    id: 'huevo',
    palabra: 'HUEVO',
    separacion: 'HUE · VO',
    emoji: '🥚',
    imagenSeleccion: 'assets/images/items/seleccion/r1_huevo.png',
    imagenConteo: 'assets/images/items/seleccion/r1_huevo.png',
  ),
  _PalabraSilabas(
    id: 'nido',
    palabra: 'NIDO',
    separacion: 'NI · DO',
    emoji: '🪺',
    imagenSeleccion: 'assets/images/items/seleccion/tarjeta_nido.jpg',
    imagenConteo: 'assets/images/items/tarjeta_nido.png',
  ),
  _PalabraSilabas(
    id: 'hoja',
    palabra: 'HOJA',
    separacion: 'HO · JA',
    emoji: '🍃',
    imagenSeleccion: 'assets/images/items/seleccion/r1_hoja.png',
    imagenConteo: 'assets/images/items/seleccion/r1_hoja.png',
  ),
  _PalabraSilabas(
    id: 'pato',
    palabra: 'PATO',
    separacion: 'PA · TO',
    emoji: '🦆',
    imagenSeleccion: 'assets/images/items/seleccion/tarjeta_pato.jpg',
    imagenConteo: 'assets/images/items/tarjeta_pato.png',
  ),
];

const _palabrasTresSilabas = <_PalabraSilabas>[
  _PalabraSilabas(
    id: 'pelota',
    palabra: 'PELOTA',
    separacion: 'PE · LO · TA',
    emoji: '🏀',
    imagenSeleccion: 'assets/images/items/seleccion/r2_pelota.png',
    imagenConteo: 'assets/images/items/seleccion/r2_pelota.png',
  ),
  _PalabraSilabas(
    id: 'palmera',
    palabra: 'PALMERA',
    separacion: 'PAL · ME · RA',
    emoji: '🌴',
    imagenSeleccion: 'assets/images/items/seleccion/r2_palmera.png',
    imagenConteo: 'assets/images/items/seleccion/r2_palmera.png',
  ),
  _PalabraSilabas(
    id: 'tomate',
    palabra: 'TOMATE',
    separacion: 'TO · MA · TE',
    emoji: '🍅',
    imagenSeleccion: 'assets/images/items/seleccion/r2_tomate.png',
    imagenConteo: 'assets/images/items/seleccion/r2_tomate.png',
  ),
  _PalabraSilabas(
    id: 'conejo',
    palabra: 'CONEJO',
    separacion: 'CO · NE · JO',
    emoji: '🐇',
    imagenSeleccion: 'assets/images/items/seleccion/r3_conejo.png',
    imagenConteo: 'assets/images/items/seleccion/r3_conejo.png',
  ),
  _PalabraSilabas(
    id: 'manzana',
    palabra: 'MANZANA',
    separacion: 'MAN · ZA · NA',
    emoji: '🍎',
    imagenSeleccion: 'assets/images/items/seleccion/tarjeta_manzana.jpg',
    imagenConteo: 'assets/images/items/tarjeta_manzana.png',
  ),
];

const _adivinanzas = <_AdivinanzaSilabas>[
  _AdivinanzaSilabas(
    'De mí nace un dinosaurio.',
    _PalabraSilabas(
      id: 'huevo',
      palabra: 'HUEVO',
      separacion: 'HUE · VO',
      emoji: '🥚',
      imagenSeleccion: 'assets/images/items/seleccion/r1_huevo.png',
      imagenConteo: 'assets/images/items/seleccion/r1_huevo.png',
    ),
    'assets/audio/pistas/dinosilabas_adivinanza_huevo.mp3',
  ),
  _AdivinanzaSilabas(
    'Brillo en el cielo de noche.',
    _PalabraSilabas(
      id: 'luna',
      palabra: 'LUNA',
      separacion: 'LU · NA',
      emoji: '🌙',
      imagenSeleccion: 'assets/images/items/seleccion/r3_luna.png',
      imagenConteo: 'assets/images/items/seleccion/r3_luna.png',
    ),
    'assets/audio/pistas/dinosilabas_adivinanza_luna.mp3',
  ),
  _AdivinanzaSilabas(
    'Reboto cuando juegas conmigo.',
    _PalabraSilabas(
      id: 'pelota',
      palabra: 'PELOTA',
      separacion: 'PE · LO · TA',
      emoji: '🏀',
      imagenSeleccion: 'assets/images/items/seleccion/r2_pelota.png',
      imagenConteo: 'assets/images/items/seleccion/r2_pelota.png',
    ),
    'assets/audio/pistas/dinosilabas_adivinanza_pelota.mp3',
  ),
  _AdivinanzaSilabas(
    'Tengo orejas largas y salto.',
    _PalabraSilabas(
      id: 'conejo',
      palabra: 'CONEJO',
      separacion: 'CO · NE · JO',
      emoji: '🐇',
      imagenSeleccion: 'assets/images/items/seleccion/r3_conejo.png',
      imagenConteo: 'assets/images/items/seleccion/r3_conejo.png',
    ),
    'assets/audio/pistas/dinosilabas_adivinanza_conejo.mp3',
  ),
  _AdivinanzaSilabas(
    'Tengo alas de colores y vuelo.',
    _PalabraSilabas(
      id: 'mariposa',
      palabra: 'MARIPOSA',
      separacion: 'MA · RI · PO · SA',
      emoji: '🦋',
      imagenSeleccion: 'assets/images/items/seleccion/r3_mariposa.png',
      imagenConteo: 'assets/images/items/seleccion/r3_mariposa.png',
    ),
    'assets/audio/pistas/dinosilabas_adivinanza_mariposa.mp3',
  ),
];

class _JuegoSilabas extends StatefulWidget {
  const _JuegoSilabas({required this.actividad, required this.piezas});

  final ControlActividad actividad;
  final ComponentesActividad piezas;

  @override
  State<_JuegoSilabas> createState() => _JuegoSilabasState();
}

class _JuegoSilabasState extends State<_JuegoSilabas> {
  static final Future<Set<String>> _assets = AssetManifest.loadFromAssetBundle(
    rootBundle,
  ).then((manifest) => manifest.listAssets().toSet());

  final _azar = math.Random();
  int _rondaActual = 1;
  int _toques = 0;
  _FaseSilabas _fase = _FaseSilabas.elegir;
  _PalabraSilabas? _respuestaCorrecta;
  _AdivinanzaSilabas? _adivinanzaActual;
  List<_PalabraSilabas> _opciones = const [];

  @override
  void initState() {
    super.initState();
    _prepararRonda();
  }

  void _prepararRonda() {
    _toques = 0;
    _fase = _FaseSilabas.elegir;
    _adivinanzaActual = null;

    if (_rondaActual == 3) {
      final adivinanzas = [..._adivinanzas]..shuffle(_azar);
      _adivinanzaActual = adivinanzas.first;
      _respuestaCorrecta = adivinanzas.first.respuesta;
      _opciones = [
        adivinanzas.first.respuesta,
        adivinanzas[1].respuesta,
        adivinanzas[2].respuesta,
      ]..shuffle(_azar);
      return;
    }

    final bancoCorrecto = _rondaActual == 1
        ? _palabrasDosSilabas
        : _palabrasTresSilabas;
    final bancoDistractores = _rondaActual == 1
        ? _palabrasTresSilabas
        : _palabrasDosSilabas;
    final respuestas = [...bancoCorrecto]..shuffle(_azar);
    final distractores = [...bancoDistractores]..shuffle(_azar);
    _respuestaCorrecta = respuestas.first;
    _opciones = [respuestas.first, distractores[0], distractores[1]]
      ..shuffle(_azar);
  }

  String get _consignaRonda => switch (_rondaActual) {
    1 => 'Busca la palabra de dos sílabas.',
    2 => 'Busca la palabra de tres sílabas.',
    _ => 'Escucha la adivinanza y arrastra la respuesta al espinosaurio.',
  };

  String get _audioConsignaRonda =>
      'assets/audio/indicaciones/dinosilabas_ronda_$_rondaActual.mp3';

  Future<void> _reproducirAudio(
    String ruta, {
    bool avisarSiFalta = true,
  }) async {
    final assets = await _assets;
    if (!assets.contains(ruta)) {
      if (!mounted || !avisarSiFalta) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Audio pendiente. Guarda tu grabación en: $ruta'),
          duration: const Duration(seconds: 4),
        ),
      );
      return;
    }
    try {
      await widget.piezas.audio.reproducirLinea(ruta);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo reproducir ese audio.')),
      );
    }
  }

  void _elegir(_PalabraSilabas elegida) {
    if (!widget.actividad.jugando || _fase != _FaseSilabas.elegir) return;
    if (elegida.id != _respuestaCorrecta?.id) {
      widget.actividad.error(
        mensaje: 'No pasa nada. Prueba con otra palabra.',
        audio: 'assets/audio/reintentos/dinosilabas_no_pasa_nada.mp3',
      );
      return;
    }
    widget.actividad.acierto(
      mensaje: '¡Encontraste la palabra! Ahora toca sus sílabas.',
      audio: 'assets/audio/aciertos/dinosilabas_encontraste.mp3',
    );
    setState(() {
      _fase = _FaseSilabas.contar;
      _toques = 0;
    });
  }

  void _registrarToque() {
    if (!widget.actividad.jugando || _fase != _FaseSilabas.contar) return;
    setState(() {
      if (_toques < 10) _toques++;
    });
    _reproducirAudio(
      'assets/audio/sfx/dinosilabas_estrella.mp3',
      avisarSiFalta: false,
    );
  }

  void _borrarToques() {
    if (!widget.actividad.jugando || _fase != _FaseSilabas.contar) return;
    setState(() => _toques = 0);
  }

  void _confirmarToques() {
    final palabra = _respuestaCorrecta;
    if (!widget.actividad.jugando ||
        _fase != _FaseSilabas.contar ||
        palabra == null) {
      return;
    }
    if (_toques != palabra.cantidad) {
      widget.actividad.error(
        mensaje: 'Casi. Cuenta otra vez y vuelve a tocar ¡Listo!',
        audio: 'assets/audio/reintentos/dinosilabas_puedes_intentarlo.mp3',
      );
      return;
    }

    if (_rondaActual == 3) {
      setState(() => _fase = _FaseSilabas.victoria);
      widget.actividad.ganar(
        mensaje: '¡Completaste las tres rondas!',
        audio: 'assets/audio/victorias/dinosilabas_lo_lograste.mp3',
      );
      return;
    }

    widget.actividad.acierto(
      mensaje: '¡Listo! Vamos a la siguiente ronda.',
      audio: 'assets/audio/aciertos/dinosilabas_encontraste.mp3',
    );
    setState(() {
      _rondaActual++;
      _prepararRonda();
    });
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted && widget.actividad.jugando) {
        _reproducirAudio(_audioConsignaRonda, avisarSiFalta: false);
      }
    });
  }

  Widget _botonAudio({
    required String ruta,
    required String etiqueta,
    double tamano = 44,
  }) => IconButton.filledTonal(
    tooltip: etiqueta,
    onPressed: () => _reproducirAudio(ruta),
    iconSize: tamano * 0.56,
    constraints: BoxConstraints.tightFor(width: tamano, height: tamano),
    icon: const Icon(Icons.volume_up_rounded),
  );

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final objetivo = _respuestaCorrecta;
    final enConteo = _fase == _FaseSilabas.contar;

    if (_fase == _FaseSilabas.victoria) {
      return _pantallaVictoria(tema);
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 24),
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 980),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                color: TemaJurasico.crema.withAlpha(238),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      widget.piezas.sprite(ancho: 82, alto: 98),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            widget.piezas.consigna(
                              estilo: tema.textTheme.titleMedium?.copyWith(
                                color: TemaJurasico.tinta,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              enConteo
                                  ? 'Di la palabra y toca una estrella por sílaba.'
                                  : _consignaRonda,
                              textAlign: TextAlign.center,
                              style: tema.textTheme.bodyMedium?.copyWith(
                                color: TemaJurasico.tinta,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 4),
                      Column(
                        children: [
                          _botonAudio(
                            ruta:
                                'assets/audio/eventos/dinosilabas_bienvenida.mp3',
                            etiqueta: 'Escuchar bienvenida',
                          ),
                          _botonAudio(
                            ruta: enConteo
                                ? 'assets/audio/indicaciones/dinosilabas_indicaciones_conteo.mp3'
                                : _audioConsignaRonda,
                            etiqueta: enConteo
                                ? 'Escuchar indicaciones para contar las estrellas'
                                : 'Escuchar consigna de la ronda',
                          ),
                          widget.piezas.botonPista(tamano: 42),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              _indicadorRonda(tema),
              const SizedBox(height: 14),
              if (!enConteo)
                _faseDeEleccion(tema)
              else if (objetivo != null)
                _faseDeConteo(tema, objetivo),
              const SizedBox(height: 12),
              Center(
                child: widget.piezas.respuesta(
                  estilo: tema.textTheme.titleSmall?.copyWith(
                    color: TemaJurasico.tinta,
                    fontWeight: FontWeight.w700,
                  ),
                  animar: true,
                ),
              ),
              if (widget.piezas.pistaEscrita != null)
                Center(
                  child: widget.piezas.pista(
                    estilo: tema.textTheme.bodyMedium?.copyWith(
                      color: TemaJurasico.tinta,
                    ),
                    animar: true,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _indicadorRonda(ThemeData tema) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      for (var numero = 1; numero <= 3; numero++) ...[
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: numero == _rondaActual
                ? const Color(0xFF21684F)
                : TemaJurasico.crema.withAlpha(220),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Text(
            'Ronda $numero',
            style: tema.textTheme.labelLarge?.copyWith(
              color: numero == _rondaActual ? Colors.white : TemaJurasico.tinta,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        if (numero < 3) const SizedBox(width: 8),
      ],
    ],
  );

  Widget _faseDeEleccion(ThemeData tema) {
    if (_rondaActual == 3) return _faseDeAdivinanza(tema);
    return Column(
      children: [
        Text(
          'Elige una tarjeta',
          textAlign: TextAlign.center,
          style: tema.textTheme.titleLarge?.copyWith(
            color: TemaJurasico.tinta,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        LayoutBuilder(
          builder: (context, constraints) {
            final ancho = math
                .min(230.0, (constraints.maxWidth - 24) / 3)
                .toDouble();
            return Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final opcion in _opciones)
                  _tarjetaOpcion(
                    opcion,
                    ancho: ancho,
                    alTocar: () => _elegir(opcion),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _faseDeAdivinanza(ThemeData tema) {
    final adivinanza = _adivinanzaActual;
    if (adivinanza == null) return const SizedBox.shrink();
    return Column(
      children: [
        Card(
          color: TemaJurasico.crema.withAlpha(238),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '«${adivinanza.pista}»',
                  textAlign: TextAlign.center,
                  style: tema.textTheme.titleLarge?.copyWith(
                    color: TemaJurasico.tinta,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  children: [
                    _botonAudio(
                      ruta: adivinanza.audio,
                      etiqueta: 'Escuchar la adivinanza',
                    ),
                    _botonAudio(
                      ruta:
                          'assets/audio/indicaciones/dinosilabas_adivinanza_repetir.mp3',
                      etiqueta: 'Escuchar de nuevo la indicación',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Arrastra una respuesta al espinosaurio.',
          textAlign: TextAlign.center,
          style: tema.textTheme.bodyLarge?.copyWith(color: TemaJurasico.tinta),
        ),
        const SizedBox(height: 8),
        DragTarget<_PalabraSilabas>(
          onWillAcceptWithDetails: (_) => _fase == _FaseSilabas.elegir,
          onAcceptWithDetails: (detalle) => _elegir(detalle.data),
          builder: (context, candidatas, rechazadas) => AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            margin: const EdgeInsets.symmetric(vertical: 8),
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
            decoration: BoxDecoration(
              color: candidatas.isEmpty
                  ? TemaJurasico.crema.withAlpha(200)
                  : const Color(0xFFD5E9D9),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: const Color(0xFF21684F),
                width: candidatas.isEmpty ? 2 : 4,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                widget.piezas.sprite(ancho: 116, alto: 132),
                const SizedBox(width: 8),
                Text(
                  'Suelta aquí',
                  style: tema.textTheme.titleMedium?.copyWith(
                    color: TemaJurasico.tinta,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            final ancho = math
                .min(220.0, (constraints.maxWidth - 24) / 3)
                .toDouble();
            return Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final opcion in _opciones)
                  Draggable<_PalabraSilabas>(
                    data: opcion,
                    feedback: Material(
                      color: Colors.transparent,
                      child: _contenidoTarjeta(opcion, ancho: ancho),
                    ),
                    childWhenDragging: Opacity(
                      opacity: 0.35,
                      child: _tarjetaOpcion(
                        opcion,
                        ancho: ancho,
                        alTocar: () => _elegir(opcion),
                      ),
                    ),
                    child: _tarjetaOpcion(
                      opcion,
                      ancho: ancho,
                      alTocar: () => _elegir(opcion),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _tarjetaOpcion(
    _PalabraSilabas palabra, {
    required double ancho,
    required VoidCallback alTocar,
  }) => Semantics(
    button: true,
    label: palabra.palabra,
    child: SizedBox(
      width: ancho,
      child: Card(
        clipBehavior: Clip.antiAlias,
        color: const Color(0xFFFFF8E7),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: Color(0xFF21684F), width: 2),
        ),
        child: InkWell(
          onTap: alTocar,
          child: _contenidoTarjeta(palabra, ancho: ancho),
        ),
      ),
    ),
  );

  Widget _contenidoTarjeta(_PalabraSilabas palabra, {required double ancho}) {
    final imagenSeleccion = palabra.imagenSeleccion;
    if (imagenSeleccion != null) {
      return Image.asset(
        imagenSeleccion,
        width: ancho,
        height: ancho * 1.75,
        fit: BoxFit.cover,
      );
    }

    final imagenConteo = palabra.imagenConteo;
    if (imagenConteo != null) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: ancho,
            height: ancho * 0.92,
            child: Image.asset(
              imagenConteo,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 7),
            child: Text(
              palabra.palabra,
              style: const TextStyle(
                color: Color(0xFF21684F),
                fontSize: 19,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      );
    }
    return SizedBox(
      height: ancho * 1.12,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              palabra.palabra,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF21684F),
                fontSize: 19,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            palabra.emoji,
            style: TextStyle(fontSize: math.min(66.0, ancho * 0.38)),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _faseDeConteo(ThemeData tema, _PalabraSilabas palabra) =>
      LayoutBuilder(
        builder: (context, constraints) {
          final tarjeta = _tarjetaCompleta(palabra);
          final contador = _panelConteo(tema, palabra);
          if (constraints.maxWidth < 680) {
            return Column(
              children: [tarjeta, const SizedBox(height: 12), contador],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              tarjeta,
              const SizedBox(width: 18),
              Expanded(child: contador),
            ],
          );
        },
      );

  Widget _tarjetaCompleta(_PalabraSilabas palabra) {
    final imagenConteo = palabra.imagenConteo;
    if (imagenConteo != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Image.asset(
          imagenConteo,
          width: 184,
          height: 322,
          fit: BoxFit.cover,
        ),
      );
    }
    return Container(
      width: 184,
      height: 322,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E7),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF21684F), width: 3),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            palabra.palabra,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF21684F),
              fontSize: 25,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(palabra.emoji, style: const TextStyle(fontSize: 72)),
          Text(
            palabra.separacion,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF21684F),
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const Text(
            'Di la palabra y toca una estrella por sílaba.',
            textAlign: TextAlign.center,
            style: TextStyle(color: TemaJurasico.tinta, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _panelConteo(ThemeData tema, _PalabraSilabas palabra) => Card(
    color: TemaJurasico.crema.withAlpha(238),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Di «${palabra.palabra.toLowerCase()}» y toca una estrella por sílaba.',
            textAlign: TextAlign.center,
            style: tema.textTheme.titleMedium?.copyWith(
              color: TemaJurasico.tinta,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              palabra.separacion,
              style: tema.textTheme.headlineSmall?.copyWith(
                color: const Color(0xFF21684F),
                fontWeight: FontWeight.w900,
                letterSpacing: 1.4,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Semantics(
            button: true,
            label: 'Toca una vez para registrar una sílaba',
            child: Material(
              color: const Color(0xFFDDE9D4),
              borderRadius: BorderRadius.circular(22),
              child: InkWell(
                onTap: _registrarToque,
                borderRadius: BorderRadius.circular(22),
                child: Container(
                  constraints: const BoxConstraints(minHeight: 132),
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 4,
                        runSpacing: 2,
                        children: [
                          for (var indice = 0; indice < _toques; indice++)
                            const Icon(
                              Icons.star_rounded,
                              color: Color(0xFFF2B63D),
                              size: 38,
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      const Icon(
                        Icons.star_outline_rounded,
                        color: Color(0xFF21684F),
                        size: 48,
                      ),
                      Text(
                        'Toca aquí',
                        style: tema.textTheme.titleSmall?.copyWith(
                          color: TemaJurasico.tinta,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Toques: $_toques',
            textAlign: TextAlign.center,
            style: tema.textTheme.bodyLarge?.copyWith(
              color: TemaJurasico.tinta,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: _borrarToques,
                icon: const Icon(Icons.backspace_outlined),
                label: const Text('Borrar'),
              ),
              FilledButton.icon(
                onPressed: _confirmarToques,
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('¡Listo!'),
              ),
              _botonAudio(
                ruta: palabra.audio,
                etiqueta: 'Escuchar ${palabra.palabra.toLowerCase()}',
                tamano: 48,
              ),
            ],
          ),
        ],
      ),
    ),
  );

  Widget _pantallaVictoria(ThemeData tema) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Card(
          color: TemaJurasico.crema.withAlpha(242),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.emoji_events_rounded,
                  size: 72,
                  color: Color(0xFFE1A72E),
                ),
                const SizedBox(height: 8),
                Text(
                  '¡Dino Sílabas completado!',
                  textAlign: TextAlign.center,
                  style: tema.textTheme.headlineSmall?.copyWith(
                    color: TemaJurasico.tinta,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                widget.piezas.sprite(ancho: 132, alto: 148),
                const Text(
                  '¡Contaste todas las palabras y resolviste la adivinanza!',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: TemaJurasico.tinta),
                ),
                const SizedBox(height: 18),
                _botonAudio(
                  ruta: 'assets/audio/victorias/dinosilabas_terminaste.mp3',
                  etiqueta: 'Escuchar mensaje de finalización',
                  tamano: 52,
                ),
                const SizedBox(height: 10),
                FilledButton.icon(
                  onPressed: widget.actividad.continuar,
                  icon: const Icon(Icons.home_outlined),
                  label: const Text('Volver al menú'),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
