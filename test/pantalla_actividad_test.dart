import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lengua_materna_base/lengua_materna_base.dart';

class _AudioDelEquipo extends Fake implements ServicioAudio {
  final llamadas = <String>[];

  @override
  bool silenciado = false;

  @override
  Future<void> cambiarSilencio(bool silenciado) async {
    this.silenciado = silenciado;
    llamadas.add(silenciado ? 'silencio' : 'sonido');
  }

  @override
  Future<void> reproducirLinea(String archivo) async {
    if (!silenciado) llamadas.add(archivo);
  }

  @override
  Future<void> reproducirAcierto() => reproducirLinea('acierto');

  @override
  Future<void> detener() async => llamadas.add('detener');
}

void main() {
  testWidgets(
    'en un celular, la actividad usa los audios del reto y los detiene al salir',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(360, 640);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);

      final audio = _AudioDelEquipo();
      Ronda? rondaDevuelta;
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => FilledButton(
              onPressed: () async {
                rondaDevuelta = await Navigator.of(context).push<Ronda>(
                  MaterialPageRoute(
                    builder: (_) => PantallaActividad(
                      reto: const Reto(
                        titulo: 'Memorama',
                        consigna: 'Encuentra las parejas.',
                        audioConsigna: 'assets/audio/indicaciones/consigna.mp3',
                        pista: 'Busca las palabras que empiezan igual.',
                        audioPista: 'assets/audio/pistas/mismo_inicio.mp3',
                        audioReintento: 'assets/audio/reintentos/otra_vez.mp3',
                        audioVictoria: 'assets/audio/victorias/terminaste.mp3',
                      ),
                      servicioAudio: audio,
                      temaJurasico: const TemaJurasico(),
                      construirJuego: (_, informarIntento, jugando) => Column(
                        children: [
                          TextButton(
                            onPressed: () =>
                                informarIntento(ResultadoIntento.reintento),
                            child: const Text('Probar error'),
                          ),
                          TextButton(
                            onPressed: () =>
                                informarIntento(ResultadoIntento.avance),
                            child: const Text('Probar pareja'),
                          ),
                          TextButton(
                            onPressed: () => informarIntento(
                              ResultadoIntento.retoCompletado,
                            ),
                            child: const Text('Probar victoria'),
                          ),
                        ],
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
      expect(audio.llamadas, ['assets/audio/indicaciones/consigna.mp3']);
      await tester.tap(find.text('Repetir consigna'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Ver pista'));
      await tester.tap(find.text('Ver pista'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Probar error'));
      await tester.tap(find.text('Probar error'));
      await tester.pumpAndSettle();
      expect(
        find.text('Busca las palabras que empiezan igual.'),
        findsOneWidget,
      );
      await tester.ensureVisible(find.text('Escuchar pista'));
      await tester.tap(find.text('Escuchar pista'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Silenciar audio'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Repetir consigna'));
      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Repetir consigna'),
            )
            .onPressed,
        isNull,
      );
      await tester.ensureVisible(find.text('Probar pareja'));
      await tester.tap(find.text('Probar pareja'));
      await tester.pumpAndSettle();
      expect(find.text('¡Muy bien! Sigue así.'), findsOneWidget);
      expect(audio.llamadas.last, 'silencio');

      await tester.tap(find.byTooltip('Activar audio'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Probar pareja'));
      await tester.tap(find.text('Probar pareja'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Probar victoria'));
      await tester.tap(find.text('Probar victoria'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      await tester.ensureVisible(find.text('Continuar'));
      await tester.tap(find.text('Continuar'));
      await tester.pumpAndSettle();

      expect(rondaDevuelta?.pistasMostradas, 1);
      expect(audio.llamadas, [
        'assets/audio/indicaciones/consigna.mp3',
        'assets/audio/indicaciones/consigna.mp3',
        'assets/audio/pistas/mismo_inicio.mp3',
        'assets/audio/reintentos/otra_vez.mp3',
        'assets/audio/pistas/mismo_inicio.mp3',
        'silencio',
        'sonido',
        'acierto',
        'assets/audio/victorias/terminaste.mp3',
        'detener',
      ]);
    },
  );
}
