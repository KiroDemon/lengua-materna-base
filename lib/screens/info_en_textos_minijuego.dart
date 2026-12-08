import 'package:flutter/material.dart';

import '../state/control_actividad.dart';
import '../theme/tema_jurasico.dart';
import '../widget/componentes_actividad.dart';

// MODELO DE PREGUNTA:
class PreguntaLectura {
  const PreguntaLectura({
    required this.texto,
    required this.audioTexto,
    required this.pregunta,
    required this.pista,
    required this.audioPista,
    required this.opciones,
    required this.respuestaCorrecta,
    required this.imagenesOpciones,
    this.imagen,
  });

  final String texto;
  final String audioTexto;
  final String pregunta;
  final String pista;
  final String audioPista;
  final List<String> opciones;
  final String respuestaCorrecta;

  // Imagen de apoyo para la lectura:
  final String? imagen;

  // Una imagen independiente para cada opción:
  final List<String> imagenesOpciones;
}

// PREGUNTAS DEL MINIJUEGO:
const List<PreguntaLectura> preguntasComprension = [
  PreguntaLectura(
    texto: 'El T-Rex tiene una pelota roja',
    audioTexto: 'assets/audio/indicaciones/info_textos_audio_frase_01.mp3',
    pregunta: '¿De qué color es la pelota?',
    pista: 'Recuerda qué color se menciona al hablar de la pelota del T-Rex.',
    audioPista: 'assets/audio/pistas/info_textos_audio_pista_01.mp3',
    opciones: ['Roja', 'Azul', 'Verde'],
    respuestaCorrecta: 'Roja',
    imagen: 'assets/images/items/IMG_PREGUNT.1.png',
    imagenesOpciones: [
      'assets/images/items/PelotaRoja.png',
      'assets/images/items/PelotaAzul.png',
      'assets/images/items/PelotaVerde.png',
    ],
  ),

  PreguntaLectura(
    texto: 'El Espinosaurio tiene mucho calor después de jugar',
    audioTexto: 'assets/audio/indicaciones/info_textos_audio_frase_02.mp3',
    pregunta: '¿Qué debería comer el Espinosaurio?',
    pista: 'Piensa qué alimento frío ayuda a refrescarse cuando hace calor.',
    audioPista: 'assets/audio/pistas/info_textos_audio_pista_02.mp3',
    opciones: ['Una sopa', 'Una paleta', 'Chocolate'],
    respuestaCorrecta: 'Una paleta',
    imagen: 'assets/images/items/IMG_PREGUNT.2.png',
    imagenesOpciones: [
      'assets/images/items/Sopa.png',
      'assets/images/items/paleta.png',
      'assets/images/items/chocolate.png',
    ],
  ),

  PreguntaLectura(
    texto: 'Está lloviendo y el Triceratops sale de casa',
    audioTexto: 'assets/audio/indicaciones/info_textos_audio_frase_03.mp3',
    pregunta: '¿Qué debería llevar el Triceratops para no mojarse?',
    pista: 'Busca algo que te cubra de la lluvia.',
    audioPista: 'assets/audio/pistas/info_textos_audio_pista_03.mp3',
    opciones: ['Un osito', 'Una fruta', 'Una sombrilla'],
    respuestaCorrecta: 'Una sombrilla',
    imagen: 'assets/images/items/IMG_PREGUNT.3.png',
    imagenesOpciones: [
      'assets/images/items/Osito.png',
      'assets/images/items/Fruta.png',
      'assets/images/items/Sombrilla.png',
    ],
  ),

  PreguntaLectura(
    texto: 'El Brontosaurio es grande, el Triceratops es pequeño',
    audioTexto: 'assets/audio/indicaciones/info_textos_audio_frase_04.mp3',
    pregunta: '¿Quién es más grande?',
    pista: 'Compara el tamaño de los dos dinosaurios.',
    audioPista: 'assets/audio/pistas/info_textos_audio_pista_04.mp3',
    opciones: ['Brontosaurio', 'Triceratops'],
    respuestaCorrecta: 'Brontosaurio',
    imagen: 'assets/images/items/IMG_PREGUNT.4.png',
    imagenesOpciones: [
      'assets/images/items/Brontosaurio.png',
      'assets/images/items/Triceratops.png',
    ],
  ),

  PreguntaLectura(
    texto:
        'Un dinosaurio es rojo, otro dinosaurio es azul y también hay un dinosaurio amarillo',
    audioTexto: 'assets/audio/indicaciones/info_textos_audio_frase_05.mp3',
    pregunta: '¿Cuál dinosaurio está entre el rojo y el amarillo?',
    pista:
        'Repasa el orden de los colores que dice la frase: rojo, azul y amarillo.',
    audioPista: 'assets/audio/pistas/info_textos_audio_pista_05.mp3',
    opciones: ['Amarillo', 'Rojo', 'Azul'],
    respuestaCorrecta: 'Azul',
    imagen: 'assets/images/items/IMG_PREGUNT.5.png',
    imagenesOpciones: [
      'assets/images/items/DinoAmarillos.png',
      'assets/images/items/DinoRojo.png',
      'assets/images/items/DinoAzul.png',
    ],
  ),

  PreguntaLectura(
    texto:
        'El T-Rex tiene un carrito rojo y el Espinosaurio tiene un carrito verde',
    audioTexto: 'assets/audio/indicaciones/info_textos_audio_frase_06.mp3',
    pregunta: '¿Qué dinosaurio tiene el carrito rojo?',
    pista: 'Vuelve a escuchar quién tiene el carrito rojo.',
    audioPista: 'assets/audio/pistas/info_textos_audio_pista_06.mp3',
    opciones: ['T-Rex', 'Espinosaurio'],
    respuestaCorrecta: 'T-Rex',
    imagen: 'assets/images/items/IMG_PREGUNT.6.png',
    imagenesOpciones: [
      'assets/images/items/CarroT-rex.png',
      'assets/images/items/CarroEspinosaurio.png',
    ],
  ),
];

// WIDGET PRINCIPAL DEL MINIJUEGO:
class InfoEnTextosMinijuego extends StatefulWidget {
  const InfoEnTextosMinijuego({
    super.key,
    required this.arte,
    required this.actividad,
    required this.piezas,
    required this.audioAcierto,
    required this.audioError,
    required this.audioVuelveIntentarlo2,
    required this.audioGanaste,
    this.preguntas = preguntasComprension,
  });

  final TemaJurasico arte;
  final ControlActividad actividad;
  final ComponentesActividad piezas;
  final List<PreguntaLectura> preguntas;

  // Audios propios para las respuestas:
  final String audioAcierto;
  final String audioError;
  final String audioVuelveIntentarlo2;

  // Audio propio para la victoria:
  final String audioGanaste;

  @override
  State<InfoEnTextosMinijuego> createState() => _InfoEnTextosMinijuegoState();
}

// ESTADO Y LÓGICA DEL JUEGO:
class _InfoEnTextosMinijuegoState extends State<InfoEnTextosMinijuego> {
  int _indicePregunta = 0;
  int _vidas = 2;

  bool _victoria = false;
  bool _derrota = false;

  PreguntaLectura get _pregunta => widget.preguntas[_indicePregunta];

  // Ronda 1: pregunta 1.
  // Ronda 2: preguntas 2 y 3.
  // Ronda 3: preguntas 4, 5 y 6.
  int get _numeroRonda {
    if (_indicePregunta == 0) return 1;
    if (_indicePregunta <= 2) return 2;
    return 3;
  }

  int get _preguntaDeLaRonda {
    final inicio = switch (_numeroRonda) {
      1 => 0,
      2 => 1,
      _ => 3,
    };

    return _indicePregunta - inicio + 1;
  }

  int get _preguntasDeLaRonda {
    return switch (_numeroRonda) {
      1 => 1,
      2 => 2,
      _ => 3,
    };
  }

  // COMPROBAR RESPUESTA:
  void _responder(String opcion) {
    if (_victoria || _derrota || !widget.actividad.jugando) {
      return;
    }

    if (opcion == _pregunta.respuestaCorrecta) {
      final esUltima = _indicePregunta == widget.preguntas.length - 1;

      if (esUltima) {
        // VICTORIA: reproduce el audio personalizado de victoria.
        widget.actividad.ganar(
          mensaje: '¡Excelente! Completaste las seis preguntas.',
          audio: widget.audioGanaste,
        );

        setState(() {
          _victoria = true;
        });
      } else {
        // ACIERTO NORMAL: reproduce el audio de acierto.
        widget.actividad.acierto(
          mensaje: '¡Respuesta correcta!',
          audio: widget.audioAcierto,
        );

        setState(() {
          _indicePregunta++;
        });
      }
    } else {
      final vidasRestantes = _vidas - 1;
      widget.actividad.error(
        mensaje: vidasRestantes == 0
            ? 'Se terminaron tus vidas.'
            : 'La respuesta está escondida en la oración. Busca la palabra que pide la pregunta.',
        audio: vidasRestantes == 0
            ? widget.audioVuelveIntentarlo2
            : widget.audioError,
      );
      setState(() {
        _vidas = vidasRestantes;
        _derrota = _vidas == 0;
      });
    }
  }

  void _volverAlMenuTrasDerrota() => Navigator.of(context).pop();

  // CONSTRUCCIÓN DE LAS OPCIONES CON IMÁGENES:
  Widget _construirOpciones() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int indice = 0; indice < _pregunta.opciones.length; indice++)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                children: [
                  Image.asset(
                    _pregunta.imagenesOpciones[indice],
                    height: 100,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const SizedBox(
                        height: 100,
                        child: Icon(
                          Icons.image_not_supported,
                          size: 40,
                          color: TemaJurasico.tinta,
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 8),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: widget.actividad.jugando
                          ? () => _responder(_pregunta.opciones[indice])
                          : null,
                      child: Text(
                        _pregunta.opciones[indice],
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  // CONSTRUCCIÓN DEL TABLERO:
  @override
  Widget build(BuildContext context) {
    if (widget.preguntas.length != 6 ||
        widget.preguntas.any(
          (p) => p.opciones.length != p.imagenesOpciones.length,
        )) {
      return const Center(
        child: Text(
          'Revisa las preguntas: deben ser seis y cada opción '
          'debe tener su propia imagen.',
          textAlign: TextAlign.center,
        ),
      );
    }

    if (_victoria) return _pantallaResultado(esVictoria: true);
    if (_derrota) return _pantallaResultado(esVictoria: false);

    const estiloTexto = TextStyle(color: TemaJurasico.tinta, fontSize: 16);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Guía, consigna y botones de audio.
              Card(
                color: TemaJurasico.crema.withAlpha(228),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      widget.piezas.sprite(ancho: 78, alto: 94),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          children: [
                            widget.piezas.consigna(estilo: estiloTexto),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton.filledTonal(
                                  tooltip: 'Escuchar la frase',
                                  onPressed: widget.actividad.jugando
                                      ? () =>
                                            widget.piezas.audio.reproducirLinea(
                                              _pregunta.audioTexto,
                                            )
                                      : null,
                                  icon: const Icon(Icons.volume_up),
                                ),
                                GestureDetector(
                                  onTap: widget.actividad.jugando
                                      ? () => widget.actividad.pista(
                                          texto: _pregunta.pista,
                                          audio: _pregunta.audioPista,
                                        )
                                      : null,
                                  child: AbsorbPointer(
                                    child: widget.piezas.botonPista(tamano: 42),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Información de ronda y avance.
              Card(
                color: TemaJurasico.crema,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Text(
                        'Ronda $_numeroRonda de 3',
                        style: const TextStyle(
                          color: TemaJurasico.tinta,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),

                      Text(
                        'Pregunta $_preguntaDeLaRonda '
                        'de $_preguntasDeLaRonda',
                        style: estiloTexto,
                      ),

                      const SizedBox(height: 8),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          for (var indice = 0; indice < 2; indice++)
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 5),
                              child: Icon(
                                Icons.favorite,
                                color: indice < _vidas ? Colors.red : Colors.grey,
                                size: 26,
                              ),
                            ),
                          const SizedBox(width: 4),
                          Text('Vidas: $_vidas de 2', style: estiloTexto),
                        ],
                      ),

                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Imagen de apoyo para la lectura.
              if (_pregunta.imagen != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    _pregunta.imagen!,
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const SizedBox(
                        height: 110,
                        child: Center(
                          child: Icon(
                            Icons.menu_book_rounded,
                            size: 64,
                            color: TemaJurasico.tinta,
                          ),
                        ),
                      );
                    },
                  ),
                ),

              const SizedBox(height: 10),

              // Texto que debe leer el estudiante.
              Card(
                color: TemaJurasico.crema,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text(
                    _pregunta.texto,
                    textAlign: TextAlign.center,
                    style: estiloTexto,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Pregunta de comprensión.
              Text(
                _pregunta.pregunta,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: TemaJurasico.tinta,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              // Opciones con imágenes independientes.
              _construirOpciones(),

              // Mensaje de respuesta.
              if (widget.piezas.mensaje != null) ...[
                const SizedBox(height: 10),
                Card(
                  color: TemaJurasico.crema,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: widget.piezas.respuesta(estilo: estiloTexto),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // PANTALLA FINAL DE VICTORIA:
  Widget _pantallaResultado({required bool esVictoria}) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Card(
            color: TemaJurasico.crema,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  widget.piezas.sprite(ancho: 110, alto: 125),

                  const SizedBox(height: 12),

                  Icon(
                    esVictoria ? Icons.emoji_events : Icons.replay,
                    size: 64,
                    color: esVictoria ? Colors.amber : TemaJurasico.tinta,
                  ),

                  const SizedBox(height: 12),

                  Text(
                    esVictoria ? '¡Nivel completado!' : '¡Inténtalo de nuevo!',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: TemaJurasico.tinta,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    esVictoria
                        ? 'Respondiste correctamente las seis preguntas. ¡Muy buen trabajo!'
                        : 'Te quedaste sin vidas. Vuelve al menú para jugar otra vez.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: TemaJurasico.tinta,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 20),

                  FilledButton.icon(
                    onPressed: esVictoria
                        ? widget.actividad.continuar
                        : _volverAlMenuTrasDerrota,
                    icon: const Icon(Icons.home),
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
}
