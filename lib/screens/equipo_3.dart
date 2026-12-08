import 'package:flutter/material.dart';
import 'package:lengua_materna_base/lengua_materna_base.dart';

const botonEquipo3 = BotonTallerJurasico(
  etiqueta: 'Portadores de texto',
  arte: TemaJurasico(),
  personaje: PersonajeJurasico.cuidadora,
  reto: Reto(
    titulo: 'Portadores de texto',
    consigna: 'Arrastra la tarjeta que corresponde.',
    // Este equipo no incluyó grabaciones para esta actividad.
    audioConsigna: 'assets/audio/indicaciones/portadores_audio_consigna.mp3',
    pista: 'Piensa cuál te ayuda a aprender.',
    audioPista: 'assets/audio/pistas/portadores_audio_pista_r1.mp3',
  ),
  construirActividad: construirEquipo3,
);

Widget construirEquipo3(
  BuildContext context,
  ControlActividad actividad,
  ComponentesActividad piezas,
) {
  return TableroPortadores(actividad: actividad, piezas: piezas);
}

enum TipoAyuda { tarjeta, caja, texto }

class PasoRonda {
  const PasoRonda({
    required this.consigna,
    required this.audioConsigna,
    required this.pista,
    required this.audioPista,
    required this.cajas,
    required this.tarjetas,
    required this.respuestas,
  });

  final String consigna;
  final String audioConsigna;
  final String pista;
  final String audioPista;
  final List<String> cajas;
  final List<String> tarjetas;
  // tarjeta -> caja donde debe ir. Las tarjetas que no aparecen aquí son distractores.
  final Map<String, String> respuestas;
}

class Ronda {
  const Ronda({required this.ayuda, required this.pasos});

  final TipoAyuda ayuda;
  final List<PasoRonda> pasos;
}

const List<Ronda> _rondas = [
  // RONDA 1: reconocer. Una caja, 4 tarjetas, la pista ilumina la tarjeta.
  Ronda(
    ayuda: TipoAyuda.tarjeta,
    pasos: [
      PasoRonda(
        consigna: 'Arrastra a la caja lo que sirve para informarte y aprender.',
        audioConsigna:
            'assets/audio/indicaciones/portadores_audio_indicacion_r1.mp3',
        pista: 'Piensa cuál te ayuda a aprender.',
        audioPista: 'assets/audio/pistas/portadores_audio_pista_r1.mp3',
        cajas: ['Zona de lectura'],
        tarjetas: ['Libro', 'Periódico', 'Cómic', 'Manga'],
        respuestas: {
          'Libro': 'Zona de lectura',
          'Periódico': 'Zona de lectura',
        },
      ),
    ],
  ),
  // RONDA 2: clasificar. Dos cajas, 5 tarjetas, la pista señala la caja.
  Ronda(
    ayuda: TipoAyuda.caja,
    pasos: [
      PasoRonda(
        consigna:
            'Quiero preparar un pastel. Arrastra cada tarjeta a su caja: ¿tiene recetas o no tiene recetas?',
        audioConsigna:
            'assets/audio/indicaciones/portadores_audio_indicacion_r2.mp3',
        pista: 'Piensa en la cocina.',
        audioPista: 'assets/audio/pistas/portadores_audio_pista_r2.mp3',
        cajas: ['Tiene recetas', 'No tiene recetas'],
        tarjetas: [
          'Recetario',
          'Cuento',
          'Libro de cocina',
          'Cartel',
          'Revista de cocina',
        ],
        respuestas: {
          'Recetario': 'Tiene recetas',
          'Libro de cocina': 'Tiene recetas',
          'Revista de cocina': 'Tiene recetas',
          'Cuento': 'No tiene recetas',
          'Cartel': 'No tiene recetas',
        },
      ),
    ],
  ),
  // RONDA 3: razonar. Dos situaciones, 6 tarjetas cada una, la pista es solo texto.
  Ronda(
    ayuda: TipoAyuda.texto,
    pasos: [
      PasoRonda(
        consigna:
            'Voy a invitar a mis amigos a mi fiesta. ¿Qué necesito? Arrastra a la caja el portador correcto.',
        audioConsigna:
            'assets/audio/indicaciones/portadores_audio_indicacion_r3_1.mp3',
        pista: 'Fíjate cuál sirve para invitar a una persona.',
        audioPista: 'assets/audio/pistas/portadores_audio_pista_r3_1.mp3',
        cajas: ['Portador correcto'],
        tarjetas: [
          'Cartel',
          'Invitación',
          'Calendario',
          'Anuncio',
          'Folleto',
          'Etiqueta',
        ],
        respuestas: {'Invitación': 'Portador correcto'},
      ),
      PasoRonda(
        consigna:
            'Quiero escribirle a mi abuelita que vive lejos para contarle cómo estoy. ¿Qué necesito? Arrastra a la caja el portador correcto.',
        audioConsigna:
            'assets/audio/indicaciones/portadores_audio_indicacion_r3_2.mp3',
        pista: 'Piensa en algo que se escribe para una sola persona.',
        audioPista: 'assets/audio/pistas/portadores_audio_pista_r3_2.mp3',
        cajas: ['Portador correcto'],
        tarjetas: [
          'Anuncio',
          'Menú',
          'Carta',
          'Folleto',
          'Invitación',
          'Cartel',
        ],
        respuestas: {'Carta': 'Portador correcto'},
      ),
    ],
  ),
];

class TableroPortadores extends StatefulWidget {
  const TableroPortadores({
    super.key,
    required this.actividad,
    required this.piezas,
  });

  final ControlActividad actividad;
  final ComponentesActividad piezas;

  @override
  State<TableroPortadores> createState() => _TableroPortadoresState();
}

class _TableroPortadoresState extends State<TableroPortadores> {
  static const Color _cafe = Color(0xFF4E342E);
  static const Color _cafeClaro = Color(0xFF8D6E63);
  static const Color _verde = Color(0xFF2E7D32);
  static const Color _crema = Color(0xEEFFF3D6);

  int _indiceRonda = 0;
  int _indicePaso = 0;
  final Map<String, List<String>> _colocadas = {};
  bool _terminada = false;
  bool _mostrarRespuesta = false;
  String? _tarjetaResaltada;
  String? _cajaResaltada;

  Ronda get _ronda => _rondas[_indiceRonda];
  PasoRonda get _paso => _ronda.pasos[_indicePaso];
  bool get _hayMasPasos => _indicePaso < _ronda.pasos.length - 1;
  bool get _esUltima => _indiceRonda == _rondas.length - 1 && !_hayMasPasos;
  int get _totalColocadas =>
      _colocadas.values.fold(0, (suma, lista) => suma + lista.length);

  bool _estaColocada(String tarjeta) =>
      _colocadas.values.any((lista) => lista.contains(tarjeta));

  void _soltar(String palabra, String caja) {
    if (!widget.actividad.jugando || _terminada) return;
    setState(() => _mostrarRespuesta = true);

    if (_paso.respuestas[palabra] != caja) {
      widget.actividad.error(
        mensaje: 'Casi. Escucha otra vez e inténtalo de nuevo.',
      );
      return;
    }

    setState(() {
      _colocadas.putIfAbsent(caja, () => []).add(palabra);
      _tarjetaResaltada = null;
      _cajaResaltada = null;
    });
    Future<void>.delayed(const Duration(milliseconds: 250), () {
      if (mounted && widget.actividad.jugando) {
        widget.piezas.audio.reproducirLinea(_paso.audioConsigna);
      }
    });

    if (_totalColocadas < _paso.respuestas.length) {
      widget.actividad.acierto(mensaje: '¡Muy bien, encontraste uno!');
    } else if (_esUltima) {
      widget.actividad.ganar(
        mensaje:
            'Terminaste las tres rondas. Hoy aprendiste que hay distintos materiales con texto y que cada uno sirve para algo diferente.',
      );
    } else {
      setState(() => _terminada = true);
      widget.actividad.acierto(mensaje: '¡Muy bien, lo lograste!');
    }
  }

  void _avanzar() {
    setState(() {
      if (_hayMasPasos) {
        _indicePaso++;
      } else {
        _indiceRonda++;
        _indicePaso = 0;
      }
      _colocadas.clear();
      _terminada = false;
      _mostrarRespuesta = false;
      _tarjetaResaltada = null;
      _cajaResaltada = null;
    });
  }

  void _pedirPista() {
    widget.actividad.pista(texto: _paso.pista, audio: _paso.audioPista);

    String? tarjeta;
    String? caja;
    for (final t in _paso.tarjetas) {
      if (_paso.respuestas.containsKey(t) && !_estaColocada(t)) {
        tarjeta = t;
        caja = _paso.respuestas[t];
        break;
      }
    }

    setState(() {
      _tarjetaResaltada = _ronda.ayuda == TipoAyuda.tarjeta ? tarjeta : null;
      _cajaResaltada = _ronda.ayuda == TipoAyuda.caja ? caja : null;
    });

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      setState(() {
        _tarjetaResaltada = null;
        _cajaResaltada = null;
      });
    });
  }

  Widget _tarjeta(
    String palabra, {
    bool compacta = false,
    bool resaltada = false,
  }) {
    return Container(
      width: compacta ? 100 : 130,
      height: compacta ? 44 : 72,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.amber.shade200,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: resaltada ? Colors.green : Colors.brown,
          width: resaltada ? 5 : 2,
        ),
        boxShadow: resaltada
            ? const [
                BoxShadow(
                  color: Colors.greenAccent,
                  blurRadius: 14,
                  spreadRadius: 4,
                ),
              ]
            : null,
      ),
      child: Text(
        palabra,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: compacta ? 14 : 20,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _tarjetaArrastrable(String palabra) {
    final resaltada = _tarjetaResaltada == palabra;
    return Draggable<String>(
      data: palabra,
      feedback: Material(
        color: Colors.transparent,
        child: Transform.scale(scale: 1.1, child: _tarjeta(palabra)),
      ),
      childWhenDragging: Opacity(opacity: 0.3, child: _tarjeta(palabra)),
      child: _tarjeta(palabra, resaltada: resaltada),
    );
  }

  Widget _caja(String nombre, bool compacta) {
    return DragTarget<String>(
      onAcceptWithDetails: (detalles) => _soltar(detalles.data, nombre),
      builder: (context, candidatos, rechazados) {
        final activa = candidatos.isNotEmpty;
        final conPista = _cajaResaltada == nombre;
        final colocadas = _colocadas[nombre] ?? [];
        return Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 110),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: activa
                ? Colors.green.shade100
                : (conPista ? Colors.yellow.shade100 : const Color(0xF2FFF8E1)),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: activa
                  ? Colors.green
                  : (conPista ? Colors.orange : _cafeClaro),
              width: conPista ? 5 : 3,
            ),
          ),
          child: Column(
            children: [
              Text(
                nombre,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: _verde,
                ),
              ),
              const SizedBox(height: 6),
              if (colocadas.isEmpty)
                const Text(
                  'Suelta aquí',
                  style: TextStyle(fontSize: 16, color: _cafeClaro),
                )
              else
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: colocadas
                      .map((t) => _tarjeta(t, compacta: compacta))
                      .toList(),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _panelConsigna(String situacion) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: _crema,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _cafeClaro, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: _verde,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'Ronda ${_indiceRonda + 1} de ${_rondas.length}$situacion',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            _paso.consigna,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: _cafe,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pendientes = _paso.tarjetas.where((t) => !_estaColocada(t)).toList();
    final situacion = _ronda.pasos.length > 1
        ? ' · Situación ${_indicePaso + 1} de ${_ronda.pasos.length}'
        : '';

    final contenido = Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _panelConsigna(situacion),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        IconButton.filledTonal(
                          tooltip: 'Escuchar la consigna',
                          onPressed: widget.actividad.jugando
                              ? () => widget.piezas.audio.reproducirLinea(
                                  _paso.audioConsigna,
                                )
                              : null,
                          icon: const Icon(Icons.volume_up),
                        ),
                        const SizedBox(width: 12),
                        IconButton.filled(
                          iconSize: 28,
                          onPressed: _pedirPista,
                          style: IconButton.styleFrom(
                            backgroundColor: const Color(0xFFFFE082),
                            foregroundColor: const Color(0xFFEF6C00),
                            side: const BorderSide(color: _cafeClaro, width: 2),
                          ),
                          icon: const Icon(Icons.lightbulb),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              widget.piezas.sprite(ancho: 80, alto: 100),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < _paso.cajas.length; i++) ...[
                if (i > 0) const SizedBox(width: 12),
                Expanded(child: _caja(_paso.cajas[i], _paso.cajas.length > 1)),
              ],
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 12,
            runSpacing: 10,
            children: pendientes.map(_tarjetaArrastrable).toList(),
          ),
          const SizedBox(height: 8),
          widget.piezas.pista(animar: true, visible: widget.actividad.jugando),
          Opacity(
            opacity: _mostrarRespuesta ? 1 : 0,
            child: widget.piezas.respuesta(animar: true),
          ),
          if (_terminada && !_esUltima)
            FilledButton.icon(
              onPressed: _avanzar,
              icon: const Icon(Icons.arrow_forward),
              label: Text(
                _hayMasPasos ? 'Siguiente situación' : 'Siguiente ronda',
              ),
            ),
          if (widget.actividad.ronda.completada) widget.piezas.botonContinuar(),
        ],
      ),
    );

    return LayoutBuilder(
      builder: (context, restricciones) {
        return FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.topCenter,
          child: SizedBox(width: restricciones.maxWidth, child: contenido),
        );
      },
    );
  }
}
