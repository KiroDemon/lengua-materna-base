import 'package:flutter/material.dart';
import 'package:lengua_materna_base/lengua_materna_base.dart';

const botonEquipo5 = BotonTallerJurasico(
  etiqueta: 'Fonemas y vocales',
  arte: TemaJurasico(),
  personaje: PersonajeJurasico.triceratops,
  reto: Reto(
    titulo: 'Fonemas y vocales',
    consigna: 'Observa, identifica el sonido y elige la vocal correcta.',
    audioConsigna: 'assets/audio/indicaciones/equipo_5_consigna_general.mp3',
    pista: 'Pronuncia la palabra en voz alta y fíjate en cómo suena la vocal.',
    audioPista: 'assets/audio/pistas/equipo_5_pista_general.mp3',
  ),
  construirActividad: construirEquipo5,
);

Widget construirEquipo5(
  BuildContext context,
  ControlActividad actividad,
  ComponentesActividad piezas,
) {
  return _TableroEquipo5(actividad: actividad, piezas: piezas);
}

class _ItemPalabra {
  final String prompt;
  final String audioPrompt;
  final String imagen;
  final String vocalCorrecta;
  final String textoPista;
  final String audioPista;
  final String mensajeAcierto;
  final String audioAcierto;
  final String mensajeVictoria;
  final String audioVictoria;

  const _ItemPalabra({
    required this.prompt,
    required this.audioPrompt,
    required this.imagen,
    required this.vocalCorrecta,
    required this.textoPista,
    required this.audioPista,
    required this.mensajeAcierto,
    required this.audioAcierto,
    required this.mensajeVictoria,
    required this.audioVictoria,
  });
}

class _RondaJuego {
  final String tituloRonda;
  final List<_ItemPalabra> palabras;

  const _RondaJuego({required this.tituloRonda, required this.palabras});
}

class _TableroEquipo5 extends StatefulWidget {
  final ControlActividad actividad;
  final ComponentesActividad piezas;

  const _TableroEquipo5({required this.actividad, required this.piezas});

  @override
  State<_TableroEquipo5> createState() => _TableroEquipo5State();
}

class _TableroEquipo5State extends State<_TableroEquipo5> {
  int _indiceRonda = 0;
  int _indicePalabra = 0;
  bool _palabraResuelta = false;

  final List<String> _opcionesVocales = const ['A', 'E', 'I', 'O', 'U'];

  static const String _audioError =
      'assets/audio/pistas/equipo_5_error_reintentar.mp3';
  static const String _audioVictoriaFinal =
      'assets/audio/aciertos/equipo_5_victoria.mp3';

  // 3 rondas con 3 palabras cada una: A, E y mixta
  final List<_RondaJuego> _rondas = const [
    _RondaJuego(
      tituloRonda: 'Ronda 1 de 3 · Palabras con A',
      palabras: [
        _ItemPalabra(
          prompt: '¿Con qué vocal empieza ARCOÍRIS?',
          audioPrompt:
              'assets/audio/indicaciones/vocales_audio_indicacion_arcoiris.mp3',
          imagen: 'assets/images/characters/equipo_5_arcoiris.png',
          vocalCorrecta: 'A',
          textoPista: 'Escucha cómo inicia la palabra arcoíris: ¡Aaa-rcoíris!',
          audioPista: 'assets/audio/pistas/equipo_5_pista_arcoiris.mp3',
          mensajeAcierto: '¡Muy bien! Arcoíris empieza con A.',
          audioAcierto: 'assets/audio/aciertos/equipo_5_acierto_arcoiris.mp3',
          mensajeVictoria: '¡Genial!',
          audioVictoria: _audioVictoriaFinal,
        ),
        _ItemPalabra(
          prompt: '¿Con qué vocal empieza AGUA?',
          audioPrompt:
              'assets/audio/indicaciones/vocales_audio_indicacion_agua.mp3',
          imagen: 'assets/images/characters/equipo_5_agua.png',
          vocalCorrecta: 'A',
          textoPista: 'Fíjate en el primer sonido de agua: ¡Aaa-gua!',
          audioPista: 'assets/audio/pistas/equipo_5_pista_agua.mp3',
          mensajeAcierto: '¡Excelente! Agua empieza con A.',
          audioAcierto: 'assets/audio/aciertos/equipo_5_acierto_agua.mp3',
          mensajeVictoria: '¡Genial!',
          audioVictoria: _audioVictoriaFinal,
        ),
        _ItemPalabra(
          prompt: '¿Con qué vocal empieza ALA?',
          audioPrompt:
              'assets/audio/indicaciones/vocales_audio_indicacion_ala.mp3',
          imagen: 'assets/images/characters/equipo_5_ala.png',
          vocalCorrecta: 'A',
          textoPista: 'Escucha el inicio de ala: ¡Aaa-la!',
          audioPista: 'assets/audio/pistas/equipo_5_pista_ala.mp3',
          mensajeAcierto: '¡Súper! Ala empieza con A y terminamos la Ronda 1.',
          audioAcierto: 'assets/audio/aciertos/equipo_5_acierto_ala.mp3',
          mensajeVictoria: '¡Genial!',
          audioVictoria: _audioVictoriaFinal,
        ),
      ],
    ),
    _RondaJuego(
      tituloRonda: 'Ronda 2 de 3 · Palabras con E',
      palabras: [
        _ItemPalabra(
          prompt: '¿Con qué vocal empieza ELEFANTE?',
          audioPrompt:
              'assets/audio/indicaciones/vocales_audio_indicacion_elefante.mp3',
          imagen: 'assets/images/characters/equipo_5_elefante.png',
          vocalCorrecta: 'E',
          textoPista: 'Escucha el primer sonido de elefante: ¡Eee-lefante!',
          audioPista: 'assets/audio/pistas/equipo_5_pista_elefante.mp3',
          mensajeAcierto: '¡Muy bien! Elefante empieza con E.',
          audioAcierto: 'assets/audio/aciertos/equipo_5_acierto_elefante.mp3',
          mensajeVictoria: '¡Genial!',
          audioVictoria: _audioVictoriaFinal,
        ),
        _ItemPalabra(
          prompt: '¿Con qué vocal empieza ESTRELLA?',
          audioPrompt:
              'assets/audio/indicaciones/vocales_audio_indicacion_estrella.mp3',
          imagen: 'assets/images/characters/equipo_5_estrella.png',
          vocalCorrecta: 'E',
          textoPista: 'Fíjate cómo empieza estrella: ¡Eee-strella!',
          audioPista: 'assets/audio/pistas/equipo_5_pista_estrella.mp3',
          mensajeAcierto: '¡Correcto! Estrella empieza con E.',
          audioAcierto: 'assets/audio/aciertos/equipo_5_acierto_estrella.mp3',
          mensajeVictoria: '¡Genial!',
          audioVictoria: _audioVictoriaFinal,
        ),
        _ItemPalabra(
          prompt: '¿Con qué vocal empieza ESCOBA?',
          audioPrompt:
              'assets/audio/indicaciones/vocales_audio_indicacion_escoba.mp3',
          imagen: 'assets/images/characters/equipo_5_escoba.png',
          vocalCorrecta: 'E',
          textoPista: 'Escucha el inicio de escoba: ¡Eee-scoba!',
          audioPista: 'assets/audio/pistas/equipo_5_pista_escoba.mp3',
          mensajeAcierto: '¡Increíble! Escoba empieza con E.',
          audioAcierto: 'assets/audio/aciertos/equipo_5_acierto_escoba.mp3',
          mensajeVictoria: '¡Genial!',
          audioVictoria: _audioVictoriaFinal,
        ),
      ],
    ),
    _RondaJuego(
      tituloRonda: 'Ronda 3 de 3 · Mixta (Completa la palabra)',
      palabras: [
        _ItemPalabra(
          prompt: 'Completa: M _ S A  (MESA)',
          audioPrompt:
              'assets/audio/indicaciones/vocales_audio_indicacion_mesa.mp3',
          imagen: 'assets/images/characters/equipo_5_mesa.png',
          vocalCorrecta: 'E',
          textoPista:
              'Di "mesa" despacio: m - E - s - a. ¿Qué vocal suena en medio?',
          audioPista: 'assets/audio/pistas/equipo_5_pista_mesa.mp3',
          mensajeAcierto: '¡Muy bien! MESA se completa con E.',
          audioAcierto: 'assets/audio/aciertos/equipo_5_acierto_mesa.mp3',
          mensajeVictoria: '¡Genial!',
          audioVictoria: _audioVictoriaFinal,
        ),
        _ItemPalabra(
          prompt: 'Completa: P _ L O  (PALO)',
          audioPrompt:
              'assets/audio/indicaciones/vocales_audio_indicacion_palo.mp3',
          imagen: 'assets/images/characters/equipo_5_palo.png',
          vocalCorrecta: 'A',
          textoPista: 'Di "palo" despacio: p - A - l - o. ¿Qué vocal falta?',
          audioPista: 'assets/audio/pistas/equipo_5_pista_palo.mp3',
          mensajeAcierto: '¡Bien hecho! PALO se completa con A.',
          audioAcierto: 'assets/audio/aciertos/equipo_5_acierto_palo.mp3',
          mensajeVictoria: '¡Genial!',
          audioVictoria: _audioVictoriaFinal,
        ),
        _ItemPalabra(
          prompt: 'Completa: L _ N A  (LUNA)',
          audioPrompt:
              'assets/audio/indicaciones/vocales_audio_indicacion_luna.mp3',
          imagen: 'assets/images/characters/equipo_5_luna.png',
          vocalCorrecta: 'U',
          textoPista: 'Di "luna" despacio: l - U - n - a. ¿Qué vocal falta?',
          audioPista: 'assets/audio/pistas/equipo_5_pista_luna.mp3',
          mensajeAcierto: '¡Excelente! LUNA se completa con U.',
          audioAcierto: 'assets/audio/aciertos/equipo_5_acierto_luna.mp3',
          mensajeVictoria: '¡Completaste las 3 rondas de vocales!',
          audioVictoria: _audioVictoriaFinal,
        ),
      ],
    ),
  ];

  void _pedirPistaPalabra() {
    if (!widget.actividad.jugando) return;
    final palabraActual = _rondas[_indiceRonda].palabras[_indicePalabra];
    widget.actividad.pista(
      texto: palabraActual.textoPista,
      audio: palabraActual.audioPista,
    );
  }

  void _evaluarVocal(String vocalElegida) {
    if (!widget.actividad.jugando || _palabraResuelta) return;

    final rondaActual = _rondas[_indiceRonda];
    final palabraActual = rondaActual.palabras[_indicePalabra];

    if (vocalElegida == palabraActual.vocalCorrecta) {
      final esUltimaPalabraDeRonda =
          _indicePalabra == rondaActual.palabras.length - 1;
      final esUltimaRonda = _indiceRonda == _rondas.length - 1;

      setState(() {
        _palabraResuelta = true;
      });

      if (esUltimaRonda && esUltimaPalabraDeRonda) {
        widget.actividad.ganar(
          mensaje: palabraActual.mensajeVictoria,
          audio: palabraActual.audioVictoria,
        );
      } else {
        widget.actividad.acierto(
          mensaje: palabraActual.mensajeAcierto,
          audio: palabraActual.audioAcierto,
        );
      }
    } else {
      widget.actividad.error(
        mensaje: 'Casi, inténtalo de nuevo.',
        audio: _audioError,
      );
    }
  }

  void _avanzar() {
    final rondaActual = _rondas[_indiceRonda];
    final esUltimaPalabraDeRonda =
        _indicePalabra == rondaActual.palabras.length - 1;

    if (!esUltimaPalabraDeRonda) {
      setState(() {
        _indicePalabra++;
        _palabraResuelta = false;
      });
    } else if (_indiceRonda < _rondas.length - 1) {
      setState(() {
        _indiceRonda++;
        _indicePalabra = 0;
        _palabraResuelta = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final ronda = _rondas[_indiceRonda];
    final palabra = ronda.palabras[_indicePalabra];
    final esUltimaPalabraDeRonda = _indicePalabra == ronda.palabras.length - 1;
    final esUltimaRonda = _indiceRonda == _rondas.length - 1;
    final textoBotonAvance = esUltimaPalabraDeRonda
        ? 'Siguiente ronda'
        : 'Siguiente palabra';

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: widget.piezas.consigna()),
              widget.piezas.sprite(ancho: 80, alto: 100),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              widget.piezas.botonAudio(tamano: 44),
              const SizedBox(width: 8),
              FilledButton.tonalIcon(
                onPressed: _pedirPistaPalabra,
                icon: const Icon(Icons.lightbulb_outline),
                label: const Text('Pista'),
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    ronda.tituloRonda,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    'Palabra ${_indicePalabra + 1} de ${ronda.palabras.length}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),
          const Spacer(),
          Image.asset(
            palabra.imagen,
            height: 220,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 220,
                width: 220,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey),
                ),
                child: const Text(
                  'Sin imagen\naún',
                  textAlign: TextAlign.center,
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          Text(
            palabra.prompt,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          TextButton.icon(
            onPressed: widget.actividad.jugando
                ? () => widget.piezas.audio.reproducirLinea(palabra.audioPrompt)
                : null,
            icon: const Icon(Icons.volume_up),
            label: const Text('Escuchar consigna'),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: _opcionesVocales.map((vocal) {
              return FilledButton(
                onPressed: () => _evaluarVocal(vocal),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  child: Text(vocal, style: const TextStyle(fontSize: 20)),
                ),
              );
            }).toList(),
          ),
          const Spacer(),
          widget.piezas.pista(animar: true, visible: widget.actividad.jugando),
          widget.piezas.respuesta(animar: true),
          const SizedBox(height: 12),
          if (_palabraResuelta && !(esUltimaRonda && esUltimaPalabraDeRonda))
            FilledButton.tonal(
              onPressed: _avanzar,
              child: Text(textoBotonAvance),
            ),
          if (widget.actividad.ronda.completada) widget.piezas.botonContinuar(),
        ],
      ),
    );
  }
}
