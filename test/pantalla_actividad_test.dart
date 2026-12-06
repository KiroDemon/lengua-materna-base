import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lengua_materna_base/lengua_materna_base.dart';

class _AudioDelEquipo extends Fake implements ServicioAudio {
  final llamadas = <String>[];

  @override
  Future<void> reproducirLinea(String archivo) async => llamadas.add(archivo);

  @override
  Future<void> reproducirReintento() async => llamadas.add('reintento');

  @override
  Future<void> detener() async => llamadas.add('detener');
}

void main() {
  testWidgets('la pantalla usa el audio del equipo y lo detiene al salir', (
    tester,
  ) async {
    final audio = _AudioDelEquipo();
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => FilledButton(
            onPressed: () {
              Navigator.of(context).push<Ronda>(
                MaterialPageRoute(
                  builder: (_) => PantallaActividad(
                    reto: const Reto(
                      titulo: 'Memorama',
                      consigna: 'Encuentra las parejas.',
                      audioConsigna: 'assets/audio/consigna.mp3',
                      pista: 'Busca las palabras que empiezan igual.',
                    ),
                    servicioAudio: audio,
                    construirJuego: (_, informarIntento, jugando) =>
                        FilledButton(
                          onPressed: () =>
                              informarIntento(ResultadoIntento.reintento),
                          child: const Text('Probar error'),
                        ),
                  ),
                ),
              );
            },
            child: const Text('Abrir'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Escuchar consigna'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Repetir consigna'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Probar error'));
    await tester.pumpAndSettle();
    expect(find.text('Busca las palabras que empiezan igual.'), findsOneWidget);
    await tester.tap(find.byTooltip('Salir de la actividad'));
    await tester.pumpAndSettle();

    expect(audio.llamadas, [
      'assets/audio/consigna.mp3',
      'assets/audio/consigna.mp3',
      'reintento',
      'detener',
    ]);
  });
}
