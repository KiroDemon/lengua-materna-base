import 'package:flutter/material.dart';

import '../models/dialogos_guia.dart';
import '../models/personaje_jurasico.dart';
import '../models/reto.dart';
import '../services/servicio_audio.dart';
import '../state/control_actividad.dart';
import '../theme/tema_jurasico.dart';
import '../widget/componentes_actividad.dart';
import '../widget/opcion_huevo.dart';
import '../widget/boton_taller_jurasico.dart';
import 'carga_taller_jurasico.dart';
import 'menu_taller_jurasico.dart';

const _reto = Reto(
  titulo: 'Palabras con M',
  consigna: '¿Qué palabra empieza con M?',
  audioConsigna: 'assets/audio/indicaciones/palabras_con_m.mp3',
  audioPista: 'assets/audio/pistas/escucha_el_inicio.mp3',
  pista: 'Escucha el inicio de «mano». ¿Qué opción empieza igual?',
);

class InicioEjemplo extends StatelessWidget {
  const InicioEjemplo({super.key, required this.arte, required this.audio});

  final TemaJurasico arte;
  final ServicioAudio audio;

  // El equipo elige el guía al registrar el juego.
  static const personaje = PersonajeJurasico.triceratops;

  @override
  Widget build(BuildContext context) {
    final guia = personaje.sprite(paquete: arte.paquete);
    final dialogos = personaje.dialogos(paquete: arte.paquete);

    return CargaTallerJurasico(
      arte: arte,
      imagenes: [
        AssetImage(guia.normal, package: guia.paquete),
        AssetImage(guia.hablando, package: guia.paquete),
        for (final archivo in [
          'boton_reanudar',
          'boton_reiniciar',
          'boton_escuchar',
          'boton_silencio',
          'boton_pausa',
          'boton_salir',
          'boton_pista',
          'boton_continuar',
        ])
          arte.recurso('ui/buttons/$archivo.png'),
        for (final archivo in ['huevo_turquesa', 'huevo_durazno', 'huevo_lila'])
          arte.recurso('ui/$archivo.png'),
      ],
      precargarAudio: () => audio.precargar([
        _reto.audioConsigna,
        ?_reto.audioPista,
        dialogos.reintento.audio,
        dialogos.acierto.audio,
        dialogos.victoria.audio,
      ]),
      menu: Builder(
        builder: (context) => MenuTallerJurasico(
          arte: arte,
          juegos: [
            BotonTallerJurasico(
              reto: _reto,
              personaje: personaje,
              arte: arte,
              servicioAudio: audio,
              etiqueta: _reto.titulo,
              alCerrar: (ronda) {
                if (ronda != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('¡Actividad completada!')),
                  );
                }
              },
              construirActividad: (context, actividad, piezas) =>
                  _JuegoDePreguntas(
                    arte: arte,
                    actividad: actividad,
                    piezas: piezas,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _JuegoDePreguntas extends StatelessWidget {
  const _JuegoDePreguntas({
    required this.arte,
    required this.actividad,
    required this.piezas,
  });

  final TemaJurasico arte;
  final ControlActividad actividad;
  final ComponentesActividad piezas;

  @override
  Widget build(BuildContext context) {
    const texto = TextStyle(color: TemaJurasico.tinta, fontSize: 16);
    final jugando = actividad.jugando;
    final mostrarAyuda = piezas.pistaEscrita != null || piezas.mensaje != null;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                color: TemaJurasico.crema.withAlpha(228),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      piezas.sprite(ancho: 82, alto: 100),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          children: [
                            piezas.consigna(estilo: texto),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                piezas.botonAudio(tamano: 42),
                                piezas.botonPista(tamano: 42),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  _opcion(
                    'Gato',
                    'huevo_turquesa.png',
                    jugando ? actividad.error : null,
                  ),
                  _opcion(
                    'Mesa',
                    'huevo_durazno.png',
                    jugando ? actividad.ganar : null,
                  ),
                  _opcion(
                    'Sol',
                    'huevo_lila.png',
                    jugando ? actividad.error : null,
                  ),
                ],
              ),
              if (mostrarAyuda)
                Card(
                  color: TemaJurasico.crema,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        piezas.respuesta(estilo: texto),
                        if (jugando) piezas.pista(estilo: texto),
                      ],
                    ),
                  ),
                ),
              if (actividad.ronda.completada)
                Center(child: piezas.botonContinuar(tamano: 52)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _opcion(String palabra, String huevo, VoidCallback? pulsar) =>
      Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 3),
          child: OpcionHuevo(
            arte: arte,
            archivo: huevo,
            texto: palabra,
            onPressed: pulsar,
          ),
        ),
      );
}
