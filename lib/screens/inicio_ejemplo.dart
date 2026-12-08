import 'package:flutter/material.dart';
import 'package:lengua_materna_base/lengua_materna_base.dart';

import 'equipo_1.dart';
import 'equipo_2_rimas.dart';
import 'equipo_3.dart';
import 'equipo_historia.dart';
import 'equipo_5_vocales.dart';
import 'equipo_joham.dart';
import 'equipo_silabas.dart';
import 'info_en_textos_minijuego.dart';

const _retoJoham = Reto(
  titulo: 'Ordena las actividades',
  consigna: 'Escucha la indicación y ordena los pasos de cada actividad.',
  audioConsigna: 'assets/games/joham/audio/bienvenida.mp3',
  pista:
      'Piensa qué paso debe ir primero y vuelve a intentarlo si lo necesitas.',
  audioPista: 'assets/games/joham/audio/elegir_nivel.mp3',
);

const _retoComprension = Reto(
  titulo: 'Información en textos',
  consigna: 'Lee la oración y busca ahí la información para responder.',
  audioConsigna: 'assets/audio/indicaciones/AUDIO_INSTRUCCION.mp3',
  pista: 'Busca en la oración las palabras que responde la pregunta.',
);

const _botonJoham = BotonTallerJurasico(
  etiqueta: 'Ordena las actividades',
  arte: TemaJurasico(),
  personaje: PersonajeJurasico.cuidadora,
  reto: _retoJoham,
  construirActividad: construirActividadJoham,
);

Widget construirActividadComprension(
  BuildContext context,
  ControlActividad actividad,
  ComponentesActividad piezas,
) {
  return InfoEnTextosMinijuego(
    arte: const TemaJurasico(),
    actividad: actividad,
    piezas: piezas,
    audioAcierto: 'assets/audio/sfx/acierto.wav',
    audioError: 'assets/audio/reintentos/AUDIO_INCORRECTO.mp3',
    audioVuelveIntentarlo2: 'assets/audio/reintentos/AUDIO_REINTENTAR.mp3',
    audioGanaste: 'assets/audio/victorias/AUDIO_GANASTE.mp3',
  );
}

class InicioEjemplo extends StatelessWidget {
  const InicioEjemplo({super.key, required this.arte, required this.audio});

  final TemaJurasico arte;
  final ServicioAudio audio;

  @override
  Widget build(BuildContext context) {
    return CargaTallerJurasico(
      arte: arte,
      imagenes: [
        for (final archivo in [
          'characters/cuidadora_normal.png',
          'characters/cuidadora_hablando.png',
          'characters/parasaurolophus_normal.png',
          'characters/parasaurolophus_hablando.png',
          'characters/rex_normal.png',
          'characters/rex_hablando.png',
          'characters/pteranodon_normal.png',
          'characters/pteranodon_hablando.png',
          'characters/Tarjeta_01.png',
          'characters/Tarjeta_02.png',
          'characters/Tarjeta_03.png',
          'characters/Tarjeta_04.png',
          'background/fondo_jurasico.png',
          'ui/burbuja.png',
          'ui/logo_taller_jurasico.png',
          'ui/buttons/boton_reanudar.png',
          'ui/buttons/boton_pausa.png',
          'ui/buttons/boton_salir.png',
          'ui/buttons/boton_pista.png',
          'ui/buttons/boton_escuchar.png',
          'ui/buttons/boton_continuar.png',
        ])
          arte.recurso(archivo),
      ],
      precargarAudio: () => audio.precargar([
        'assets/games/joham/audio/bienvenida.mp3',
        'assets/audio/indicaciones/equipo_1_guia_1.mp3',
        'assets/audio/indicaciones/equipo_2_consigna.mp3',
        'assets/audio/indicaciones/equipo_5_consigna_general.mp3',
        'assets/audio/indicaciones/dinosilabas_ronda_1.mp3',
        'assets/audio/indicaciones/AUDIO_INSTRUCCION.mp3',
        'assets/audio/reintentos/AUDIO_INCORRECTO.mp3',
        'assets/audio/victorias/AUDIO_GANASTE.mp3',
        'assets/audio/indicaciones/Instrucciones.mp3',
        'assets/audio/eventos/Cuento.mp3',
        'assets/audio/pistas/No_te_rindas.mp3',
        'assets/audio/reintentos/Tu_puedes.mp3',
        'assets/audio/victorias/Felicidades.mp3',
      ]),
      menu: Builder(
        builder: (context) => MenuTallerJurasico(
          arte: arte,
          juegos: [
            botonEquipo1,
            botonEquipo2Rimas,
            botonEquipo3,
            botonEquipoSilabas,
            botonEquipo5,
            BotonTallerJurasico(
              etiqueta: _retoComprension.titulo,
              arte: arte,
              personaje: PersonajeJurasico.rex,
              reto: _retoComprension,
              servicioAudio: audio,
              construirActividad: construirActividadComprension,
            ),
            botonEquipoHistoria,
            _botonJoham,
          ],
        ),
      ),
    );
  }
}
