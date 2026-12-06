import 'dart:async';

import 'package:flutter/material.dart';

import '../models/reto.dart';
import '../services/servicio_audio.dart';
import '../state/ronda.dart';
import '../theme/tema_jurasico.dart';
import '../widget/opcion_huevo.dart';
import 'pantalla_actividad.dart';

const _reto = Reto(
  titulo: 'Palabras con M',
  consigna: '¿Qué palabra empieza con M?',
  audioConsigna: 'assets/audio/indicaciones/palabras_con_m.mp3',
  audioReintento: 'assets/audio/reintentos/escucha_como_empieza.mp3',
  audioVictoria: 'assets/audio/victorias/reto_completado.mp3',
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

  @override
  void dispose() {
    unawaited(_audio?.cerrar().catchError((Object _) {}));
    super.dispose();
  }

  Future<void> _abrirEjemplo() async {
    final audio = _audio ??= ServicioAudio();
    final ronda = await Navigator.of(context).push<Ronda>(
      MaterialPageRoute(
        builder: (context) => PantallaActividad(
          reto: _reto,
          servicioAudio: audio,
          temaJurasico: widget.arte,
          construirJuego: (context, informarIntento, jugando) =>
              _JuegoDePreguntas(
                arte: widget.arte,
                informarIntento: informarIntento,
                jugando: jugando,
              ),
        ),
      ),
    );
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
                        arte.imagen(
                          'characters/dinosaurio_guia.png',
                          ancho: 172,
                          alto: 215,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Lengua Materna',
                          textAlign: TextAlign.center,
                          style: tema.textTheme.headlineSmall?.copyWith(
                            color: TemaJurasico.tinta,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _reto.titulo,
                          textAlign: TextAlign.center,
                          style: tema.textTheme.titleMedium?.copyWith(
                            color: TemaJurasico.tinta,
                          ),
                        ),
                        const SizedBox(height: 20),
                        FilledButton.icon(
                          onPressed: _abrirEjemplo,
                          icon: arte.imagen(
                            'ui/boton_reanudar.png',
                            ancho: 28,
                            alto: 28,
                          ),
                          label: const Text('Jugar ejemplo'),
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
    required this.informarIntento,
    required this.jugando,
  });

  final TemaJurasico arte;
  final ValueChanged<ResultadoIntento> informarIntento;
  final bool jugando;

  @override
  Widget build(BuildContext context) {
    const opciones = [
      ('Gato', 'huevo_turquesa.png', ResultadoIntento.reintento),
      ('Mesa', 'huevo_durazno.png', ResultadoIntento.retoCompletado),
      ('Sol', 'huevo_lila.png', ResultadoIntento.reintento),
    ];
    return Row(
      children: [
        for (final (palabra, huevo, resultado) in opciones)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: OpcionHuevo(
                arte: arte,
                archivo: huevo,
                texto: palabra,
                onPressed: jugando ? () => informarIntento(resultado) : null,
              ),
            ),
          ),
      ],
    );
  }
}
