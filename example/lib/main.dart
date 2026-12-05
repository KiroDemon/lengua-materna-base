import 'package:flutter/material.dart';
import 'package:lengua_materna_base/lengua_materna_base.dart';

void main() => runApp(const EjemploLenguaMaterna());

const _reto = Reto(
  titulo: 'Palabras con M',
  consigna: '¿Qué palabra empieza con M?',
  audioConsigna: 'assets/audio/palabras_con_m.mp3',
  pista: 'Escucha el inicio de «mano». ¿Qué opción empieza igual?',
);

class EjemploLenguaMaterna extends StatelessWidget {
  const EjemploLenguaMaterna({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lengua Materna',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF21684F),
          secondary: const Color(0xFF873F2C),
          surface: const Color(0xFFF9F7EF),
        ),
      ),
      home: const _InicioEjemplo(),
    );
  }
}

class _InicioEjemplo extends StatelessWidget {
  const _InicioEjemplo();

  Future<void> _abrirEjemplo(BuildContext context) async {
    final ronda = await Navigator.of(context).push<Ronda>(
      MaterialPageRoute(
        builder: (context) => PantallaActividad(
          reto: _reto,
          construirJuego: (context, informarIntento, jugando) =>
              _JuegoDePreguntas(informarIntento: informarIntento),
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
                    child: const ExcludeSemantics(
                      child: Text('🦕', style: TextStyle(fontSize: 94)),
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
  const _JuegoDePreguntas({required this.informarIntento});

  final ValueChanged<ResultadoIntento> informarIntento;

  @override
  Widget build(BuildContext context) {
    const opciones = ['Gato', 'Mesa', 'Sol'];
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final palabra in opciones)
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(104, 52),
              textStyle: Theme.of(context).textTheme.titleMedium,
            ),
            onPressed: () => informarIntento(
              palabra == 'Mesa'
                  ? ResultadoIntento.retoCompletado
                  : ResultadoIntento.reintento,
            ),
            child: Text(palabra),
          ),
      ],
    );
  }
}
