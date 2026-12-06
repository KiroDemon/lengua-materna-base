import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lengua_materna_base/lengua_materna_base.dart';

class _AudioDelEquipo extends Fake implements ServicioAudio {
  final llamadas = <String>[];
  final habla = ValueNotifier(false);

  @override
  ValueNotifier<bool> get hablando => habla;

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
  Future<void> reproducirAvance() => reproducirLinea('avance');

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

  testWidgets('el modo modular permite decidir qué se muestra y cuándo', (
    tester,
  ) async {
    final audio = _AudioDelEquipo();
    addTearDown(audio.habla.dispose);
    late ControlActividad control;
    await tester.pumpWidget(
      MaterialApp(
        home: PantallaActividad.modular(
          reto: const Reto(
            titulo: 'Reto personalizado',
            consigna: 'Encuentra las tarjetas iguales.',
            audioConsigna: 'assets/audio/indicaciones/consigna.mp3',
            pista: 'Mira la primera tarjeta.',
          ),
          guia: PersonajeJurasico.raptor.sprite(),
          servicioAudio: audio,
          reproducirConsignaAlEntrar: false,
          construirActividad: (context, actividad, piezas) {
            control = actividad;
            return Stack(
              children: [
                Positioned(
                  top: 5,
                  right: 8,
                  child: piezas.sprite(ancho: 60, alto: 74),
                ),
                Positioned(
                  left: 15,
                  bottom: 12,
                  child: Column(
                    children: [
                      piezas.respuesta(animar: true),
                      piezas.pista(animar: true, visible: actividad.jugando),
                      piezas.botonAudio(tamano: 36),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byTooltip('Pausar actividad'), findsOneWidget);
    expect(find.text('Encuentra las tarjetas iguales.'), findsNothing);
    expect(audio.llamadas, isEmpty);

    Finder pose(String archivo) => find.byWidgetPredicate(
      (widget) =>
          widget is Image &&
          widget.image is AssetImage &&
          (widget.image as AssetImage).assetName.endsWith(archivo),
    );

    expect(pose('raptor_normal.png'), findsOneWidget);
    audio.habla.value = true;
    await tester.pump();
    expect(pose('raptor_hablando.png'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 150));
    expect(pose('raptor_normal.png'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 150));
    expect(pose('raptor_hablando.png'), findsOneWidget);
    audio.habla.value = false;
    await tester.pumpAndSettle();
    expect(pose('raptor_normal.png'), findsOneWidget);

    control.error(mensaje: 'Prueba otra tarjeta.', audio: 'reintento.mp3');
    await tester.pumpAndSettle();
    expect(find.text('Prueba otra tarjeta.'), findsOneWidget);
    expect(find.text('Mira la primera tarjeta.'), findsNothing);

    control.pista(texto: 'Busca el mismo comienzo.', audio: 'pista.mp3');
    await tester.pump();
    expect(tester.hasRunningAnimations, isTrue);
    await tester.pumpAndSettle();
    expect(find.text('Busca el mismo comienzo.'), findsOneWidget);
    expect(control.ronda.pistasMostradas, 1);

    control.acierto(mensaje: 'Encontraste una pareja.');
    await tester.pumpAndSettle();
    expect(control.jugando, isTrue);

    control.ganar(mensaje: '¡Encontraste todas!', audio: 'victoria.mp3');
    await tester.pump();
    expect(tester.hasRunningAnimations, isTrue);
    await tester.pumpAndSettle();
    expect(find.text('¡Encontraste todas!'), findsOneWidget);
    expect(find.text('Busca el mismo comienzo.'), findsNothing);
    expect(control.ronda.pistasMostradas, 1);
    expect(control.jugando, isFalse);
    expect(audio.llamadas, [
      'reintento.mp3',
      'pista.mp3',
      'avance',
      'victoria.mp3',
    ]);
  });

  testWidgets('el botón del menú carga el personaje y diálogos elegidos', (
    tester,
  ) async {
    final audio = _AudioDelEquipo();
    addTearDown(audio.habla.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BotonTallerJurasico(
            arte: const TemaJurasico(),
            personaje: PersonajeJurasico.rex,
            servicioAudio: audio,
            etiqueta: 'Abrir taller',
            reproducirConsignaAlEntrar: false,
            reto: const Reto(
              titulo: 'Memorama del equipo',
              consigna: 'Encuentra las parejas.',
              audioConsigna: 'assets/audio/indicaciones/consigna.mp3',
              pista: 'Mira el inicio de la palabra.',
            ),
            construirActividad: (context, actividad, piezas) => Column(
              children: [
                piezas.sprite(),
                piezas.respuesta(),
                TextButton(
                  onPressed: actividad.error,
                  child: const Text('Fallar'),
                ),
                TextButton(
                  onPressed: actividad.acierto,
                  child: const Text('Acertar'),
                ),
                TextButton(
                  onPressed: actividad.ganar,
                  child: const Text('Ganar'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Abrir taller'));
    await tester.pumpAndSettle();
    expect(find.text('Memorama del equipo'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName.endsWith('rex_normal.png'),
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('Fallar'));
    await tester.pumpAndSettle();
    expect(
      find.text('Respira y prueba otra opción. ¡Tú puedes!'),
      findsOneWidget,
    );
    await tester.tap(find.text('Acertar'));
    await tester.pumpAndSettle();
    expect(find.text('¡Qué gran acierto!'), findsOneWidget);
    await tester.tap(find.text('Ganar'));
    await tester.pumpAndSettle();
    expect(
      find.text('¡Rugido de victoria! Completaste el reto.'),
      findsOneWidget,
    );
    expect(audio.llamadas, [
      'assets/audio/reintentos/rex.mp3',
      'assets/audio/aciertos/rex.mp3',
      'assets/audio/victorias/rex.mp3',
    ]);
  });
}
