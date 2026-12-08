import 'package:flutter/material.dart';
import 'package:lengua_materna_base/lengua_materna_base.dart';

final List<Map<String, dynamic>> preguntas = [
  {
    'pregunta': '¿Qué significa esta señal?',
    'preguntaAudio': 'assets/audio/indicaciones/equipo_1_guia_1.mp3',
    'respuesta': 'Peligro',
    'imagen': 'assets/images/items/peligro.png',
    'Pista': 'Significa que algo malo puede pasar',
    'pistaAudio': 'assets/audio/pistas/equipo_1_pista_1.mp3',
    'opciones': ['Peligro', 'De vuelta', 'Adelante'],
  },
  {
    'pregunta': '¿Qué significa esta otra señal?',
    'preguntaAudio': 'assets/audio/indicaciones/equipo_1_guia_2.mp3',
    'respuesta': 'Silencio',
    'imagen': 'assets/images/items/silencio.png',
    'Pista': 'En este lugar no se puede hablar',
    'pistaAudio': 'assets/audio/pistas/equipo_1_pista_2.mp3',
    'opciones': ['Precaucion', 'Silencio', 'Alto'],
  },
  {
    'pregunta': '¿Qué significa esta última señal?',
    'preguntaAudio': 'assets/audio/indicaciones/equipo_1_guia_3.mp3',
    'respuesta': 'Electricidad',
    'imagen': 'assets/images/items/electricidad.png',
    'Pista': 'Aqui hay cables y mucha corriente',
    'pistaAudio': 'assets/audio/pistas/equipo_1_pista_3.mp3',
    'opciones': ['No correr', 'Suelo mojado', 'Electricidad'],
  },
];

const botonEquipo1 = BotonTallerJurasico(
  etiqueta: 'Señales y pictogramas',
  arte: TemaJurasico(),
  personaje: PersonajeJurasico.parasaurolophus,
  reto: Reto(
    titulo: 'Peligro',
    consigna: '¿Qué significa esta señal?',
    audioConsigna: 'assets/audio/indicaciones/equipo_1_guia_1.mp3',
    pista: 'Significa que algo malo puede pasar',
  ),
  construirActividad: construirEquipo1,
);

Widget construirEquipo1(
  BuildContext context,
  ControlActividad actividad,
  ComponentesActividad piezas,
) {
  return _ActividadSenales(actividad: actividad, piezas: piezas);
}

class _ActividadSenales extends StatefulWidget {
  const _ActividadSenales({required this.actividad, required this.piezas});

  final ControlActividad actividad;
  final ComponentesActividad piezas;

  @override
  State<_ActividadSenales> createState() => _ActividadSenalesState();
}

class _ActividadSenalesState extends State<_ActividadSenales> {
  int _indice = 0;
  String? _soltada;
  bool _verPista = false;
  bool _terminado = false;

  Future<void> _reproducir(String? ruta) async {
    if (ruta == null || !mounted) return;
    try {
      await widget.piezas.audio.reproducirLinea(ruta);
    } catch (e) {
      debugPrint('No se pudo reproducir $ruta: $e');
    }
  }

  void _revisarRespuesta(String respuesta) {
    if (_terminado) return;

    final pregunta = preguntas[_indice];

    if (pregunta['respuesta'] != respuesta) {
      widget.actividad.error(mensaje: '¡Inténtalo de nuevo!');
      return;
    }

    // Muestra la respuesta dentro del cuadro
    setState(() => _soltada = respuesta);

    if (_indice < preguntas.length - 1) {
      widget.actividad.acierto(mensaje: '¡Correcto!');

      // Pequeña pausa para que se vea la respuesta en el cuadro
      Future.delayed(const Duration(milliseconds: 1000), () {
        if (!mounted) return;
        setState(() {
          _indice++;
          _soltada = null;
          _verPista = false;
        });
        _reproducir(preguntas[_indice]['preguntaAudio'] as String?);
      });
    } else {
      // Última pregunta: se queda en pantalla, NO vuelve al inicio
      setState(() => _terminado = true);
      widget.actividad.ganar(mensaje: '¡Completaste las tres preguntas!');
    }
  }

  @override
  Widget build(BuildContext context) {
    final actividad = widget.actividad;
    final piezas = widget.piezas;
    final pregunta = preguntas[_indice];
    final opciones = List<String>.from(pregunta['opciones'] as List);

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  alignment: Alignment.center,
                  constraints: const BoxConstraints(minHeight: 110),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 24,
                  ),
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/ui/burbuja.png'),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Text(
                    pregunta['pregunta'] as String,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              piezas.sprite(ancho: 80, alto: 100),
            ],
          ),

          const SizedBox(height: 8),
          Text('Pregunta ${_indice + 1} de ${preguntas.length}'),

          Row(
            children: [
              IconButton.filled(
                iconSize: 28,
                tooltip: 'Escuchar la pregunta',
                icon: const Icon(Icons.volume_up),
                onPressed: _terminado
                    ? null
                    : () => _reproducir(pregunta['preguntaAudio'] as String?),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                iconSize: 28,
                tooltip: 'Escuchar la pista',
                icon: const Icon(Icons.lightbulb),
                onPressed: _terminado
                    ? null
                    : () {
                        _reproducir(pregunta['pistaAudio'] as String?);
                        setState(() => _verPista = true);
                      },
              ),
            ],
          ),

          const SizedBox(height: 12),

          // ---- IMAGEN DE LA SEÑAL ----
          Container(
            height: 140,
            padding: const EdgeInsets.all(8),
            child: Image.asset(
              pregunta['imagen'] as String,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stack) {
                debugPrint('No se pudo cargar la imagen: $error');
                return const Center(
                  child: Icon(Icons.image_not_supported, size: 48),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          // ---- CUADRO DONDE SE SUELTA LA RESPUESTA ----
          DragTarget<String>(
            onWillAcceptWithDetails: (_) => actividad.jugando && !_terminado,
            onAcceptWithDetails: (detalles) => _revisarRespuesta(detalles.data),
            builder: (context, candidatos, rechazados) {
              final encima = candidatos.isNotEmpty;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: double.infinity,
                height: 64,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: encima
                      ? Colors.amber.shade100
                      : (_soltada != null
                            ? Colors.green.shade100
                            : Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: encima ? Colors.amber : Colors.black38,
                    width: 2,
                  ),
                ),
                child: Text(
                  _soltada ?? 'Arrastra aquí tu respuesta',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: _soltada != null
                        ? Colors.green.shade900
                        : Colors.black54,
                  ),
                ),
              );
            },
          ),

          const Spacer(),

          // ---- OPCIONES ARRASTRABLES (se ocultan al terminar) ----
          if (!_terminado)
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: opciones.map((opcion) {
                return Draggable<String>(
                  data: opcion,
                  feedback: Material(
                    color: Colors.transparent,
                    child: _FichaRespuesta(texto: opcion, elevada: true),
                  ),
                  childWhenDragging: Opacity(
                    opacity: 0.3,
                    child: _FichaRespuesta(texto: opcion),
                  ),
                  child: _FichaRespuesta(texto: opcion),
                );
              }).toList(),
            ),

          const Spacer(),

          if (_verPista && !_terminado) Text(pregunta['Pista'] as String),
          piezas.respuesta(animar: true),
          if (actividad.ronda.completada) piezas.botonContinuar(),
        ],
      ),
    );
  }
}

class _FichaRespuesta extends StatelessWidget {
  const _FichaRespuesta({required this.texto, this.elevada = false});

  final String texto;
  final bool elevada;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: elevada ? 8 : 2,
      borderRadius: BorderRadius.circular(24),
      color: Theme.of(context).colorScheme.primary,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Text(
          texto,
          style: TextStyle(
            fontSize: 18,
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
      ),
    );
  }
}
