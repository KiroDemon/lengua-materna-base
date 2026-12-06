import 'dart:async';

import 'package:flutter/material.dart';

import '../models/personaje_jurasico.dart';
import '../models/reto.dart';
import '../services/servicio_audio.dart';
import '../state/control_actividad.dart';
import '../state/ronda.dart';
import '../theme/tema_jurasico.dart';
import '../widget/componentes_actividad.dart';
import '../widget/opcion_huevo.dart';
import '../widget/boton_taller_jurasico.dart';

const _reto = Reto(
  titulo: 'Palabras con M',
  consigna: '¿Qué palabra empieza con M?',
  audioConsigna: 'assets/audio/indicaciones/palabras_con_m.mp3',
  audioPista: 'assets/audio/pistas/escucha_el_inicio.mp3',
  pista: 'Escucha el inicio de «mano». ¿Qué opción empieza igual?',
);

class InicioEjemplo extends StatefulWidget {
  const InicioEjemplo({super.key, required this.arte});

  final TemaJurasico arte;

  @override
  State<InicioEjemplo> createState() => _InicioEjemploState();
}

class _InicioEjemploState extends State<InicioEjemplo> {
  ServicioAudio? _audio;
  PersonajeJurasico _personaje = PersonajeJurasico.triceratops;

  @override
  void dispose() {
    unawaited(_audio?.cerrar().catchError((Object _) {}));
    super.dispose();
  }

  void _notificarCierre(Ronda? ronda) {
    if (mounted && ronda != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('¡Actividad completada!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final arte = widget.arte;
    final audio = _audio ??= ServicioAudio();
    return Scaffold(
      body: arte.fondo(
        SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Card(
                  color: TemaJurasico.crema.withAlpha(239),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 18, 24, 26),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        LogoTallerJurasico(arte: arte, ancho: 248),
                        const SizedBox(height: 8),
                        Image.asset(
                          _personaje.sprite().normal,
                          package: arte.paquete,
                          width: 108,
                          height: 132,
                          fit: BoxFit.contain,
                          excludeFromSemantics: true,
                        ),

                        const SizedBox(height: 8),
                        Text(
                          _reto.titulo,
                          textAlign: TextAlign.center,
                          style: tema.textTheme.titleMedium?.copyWith(
                            color: TemaJurasico.tinta,
                          ),
                        ),
                        const SizedBox(height: 18),
                        DropdownButtonFormField<PersonajeJurasico>(
                          initialValue: _personaje,
                          decoration: const InputDecoration(labelText: 'Guía'),
                          items: [
                            for (final personaje in PersonajeJurasico.values)
                              DropdownMenuItem(
                                value: personaje,
                                child: Text(personaje.nombre),
                              ),
                          ],
                          onChanged: (personaje) {
                            if (personaje != null) {
                              setState(() => _personaje = personaje);
                            }
                          },
                        ),
                        const SizedBox(height: 18),
                        BotonTallerJurasico(
                          reto: _reto,
                          personaje: _personaje,
                          arte: arte,
                          servicioAudio: audio,
                          alCerrar: _notificarCierre,
                          etiqueta: 'Jugar ejemplo',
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
                ),
              ),
            ),
          ),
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
