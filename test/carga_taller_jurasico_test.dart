import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lengua_materna_base/lengua_materna_base.dart';

void main() {
  testWidgets('carga antes de abrir un menú con un botón por juego', (
    tester,
  ) async {
    const arte = TemaJurasico();
    const reto = Reto(
      titulo: 'Actividad',
      consigna: 'Elige una palabra.',
      audioConsigna: 'assets/audio/indicaciones/palabras_con_m.mp3',
      pista: 'Piensa en el inicio.',
    );
    final audios = Completer<void>();
    var cargas = 0;
    Widget tablero(
      BuildContext _,
      ControlActividad actividad,
      ComponentesActividad piezas,
    ) => piezas.consigna();

    await tester.pumpWidget(
      MaterialApp(
        home: CargaTallerJurasico(
          arte: arte,
          precargarAudio: () {
            cargas++;
            if (cargas == 1) {
              return Future<void>.error(StateError('Falta un recurso'));
            }
            return audios.future;
          },
          menu: MenuTallerJurasico(
            arte: arte,
            juegos: [
              BotonTallerJurasico(
                reto: reto,
                personaje: PersonajeJurasico.triceratops,
                etiqueta: 'Palabras con M',
                construirActividad: tablero,
              ),
              BotonTallerJurasico(
                reto: reto,
                personaje: PersonajeJurasico.raptor,
                etiqueta: 'Memorama',
                construirActividad: tablero,
              ),
            ],
          ),
        ),
      ),
    );

    final contexto = tester.element(find.byType(CargaTallerJurasico));
    await tester.runAsync(() async {
      await Future.wait([
        precacheImage(arte.recurso('background/fondo_jurasico.png'), contexto),
        precacheImage(arte.recurso('ui/logo_taller_jurasico.png'), contexto),
      ]);
    });
    await tester.pumpAndSettle();
    expect(find.text('Reintentar'), findsOneWidget);
    expect(find.text('Palabras con M'), findsNothing);

    await tester.tap(find.text('Reintentar'));
    await tester.pumpAndSettle();
    expect(find.text('Cargando recursos…'), findsOneWidget);
    expect(find.text('Memorama'), findsNothing);

    audios.complete();
    await tester.pumpAndSettle();
    expect(find.byType(LogoTallerJurasico), findsOneWidget);
    expect(find.text('Palabras con M'), findsOneWidget);
    expect(find.text('Memorama'), findsOneWidget);
    expect(
      find.byType(DropdownButtonFormField<PersonajeJurasico>),
      findsNothing,
    );
    expect(find.byType(CargaTallerJurasico), findsNothing);
  });
}
