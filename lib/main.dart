import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lengua_materna_base/lengua_materna_base.dart';

void main() => runApp(const EjemploLenguaMaterna());

const _spriteDinosaurio = 'assets/sprites/dinosaurio.png';

const _reto = Reto(
  titulo: 'Palabras con M',
  consigna: '¿Qué palabra empieza con M?',
  audioConsigna: 'assets/audio/indicaciones/palabras_con_m.mp3',
  audioReintento: 'assets/audio/reintentos/escucha_como_empieza.mp3',
  audioVictoria: 'assets/audio/victorias/reto_completado.mp3',
  audioPista: 'assets/audio/pistas/escucha_el_inicio.mp3',
  pista: 'Escucha el inicio de «mano». ¿Qué opción empieza igual?',
);

class EjemploLenguaMaterna extends StatelessWidget {
  const EjemploLenguaMaterna({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lengua Materna',
      debugShowCheckedModeBanner: false,
      theme: temaLenguaMaterna(),
      home: const _InicioEjemplo(),
    );
  }
}

class _InicioEjemplo extends StatefulWidget {
  const _InicioEjemplo();

  @override
  State<_InicioEjemplo> createState() => _InicioEjemploState();
}

class _InicioEjemploState extends State<_InicioEjemplo> {
  ServicioAudio? _audio;

  @override
  void dispose() {
    unawaited(_audio?.cerrar().catchError((Object _) {}));
    super.dispose();
  }

  Future<void> _abrirEjemplo(BuildContext context) async {
    final audio = _audio ??= ServicioAudio();
    final ronda = await Navigator.of(context).push<Ronda>(
      MaterialPageRoute(
        builder: (context) => PantallaActividad(
          reto: _reto,
          servicioAudio: audio,
          dinosaurio: Image.asset(_spriteDinosaurio),
          construirJuego: (context, informarIntento, jugando) =>
              _JuegoDePreguntas(
                informarIntento: informarIntento,
                jugando: jugando,
              ),
        ),
      ),
    );
    if (context.mounted && ronda != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('¡Actividad completada!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 156,
                    height: 156,
                    decoration: BoxDecoration(
                      color: colores.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Image.asset(
                      _spriteDinosaurio,
                      width: 108,
                      height: 108,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Lengua Materna',
                    textAlign: TextAlign.center,
                    style: tema.textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('Palabras con M', style: tema.textTheme.titleLarge),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: () => _abrirEjemplo(context),
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Jugar ejemplo'),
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

class _JuegoDePreguntas extends StatelessWidget {
  const _JuegoDePreguntas({
    required this.informarIntento,
    required this.jugando,
  });

  final bool jugando;

  final ValueChanged<ResultadoIntento> informarIntento;

  @override
  Widget build(BuildContext context) {
    const opciones = ['Gato', 'Mesa', 'Sol'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final palabra in opciones) ...[
          if (palabra != opciones.first) const SizedBox(height: 6),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(0, 48),
              textStyle: Theme.of(context).textTheme.titleMedium,
            ),
            onPressed: jugando
                ? () => informarIntento(
                    palabra == 'Mesa'
                        ? ResultadoIntento.retoCompletado
                        : ResultadoIntento.reintento,
                  )
                : null,
            child: Text(palabra),
          ),
        ],
      ],
    );
  }
}
