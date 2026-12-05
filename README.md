# Base de Lengua Materna

Tú haces tu juego. La base pone la pantalla de actividad, la voz del dinosaurio, el botón para repetir, la pausa y los mensajes de ayuda. Sirve para una sopa de letras, un memorama, preguntas u otro juego de Lengua Materna.

## Probar el ejemplo

Entra a la carpeta del proyecto y ejecuta:

```text
cd example
flutter pub get
flutter run -d chrome
```

Entra en **Jugar ejemplo**. Escucha la consigna, elige **Gato** para ver la pista y después **Mesa** para completar el reto. Prueba **Pausar actividad** mientras se escucha la voz. **Continuar** regresa a la pantalla de inicio del ejemplo.

## Usar la base en tu juego

1. Añade esta dependencia al bloque `dependencies` del `pubspec.yaml` de tu juego y ejecuta `flutter pub get`. Si el repositorio es privado, necesitas acceso en GitHub y Git debe estar conectado con esa cuenta.

   ```yaml
   lengua_materna_base:
     git:
       url: https://github.com/KiroDemon/lengua-materna-base.git
       ref: main
   ```

2. Crea un `Reto` con el título, la consigna escrita, una pista y la ruta del audio que grabó tu equipo. Guarda el archivo en tu juego, por ejemplo en `assets/audio/consigna.mp3`. Declara el archivo en el bloque `flutter: assets:` de tu `pubspec.yaml`.
3. Abre `PantallaActividad` y devuelve tu juego desde `construirJuego`. Puedes pasar tu propia imagen con `dinosaurio: Image.asset('assets/images/dinosaurio.png')`. Declara esa imagen en tus assets. La base muestra un dinosaurio de ejemplo si omites la imagen.

Este botón de ejemplo abre un reto con una palabra. Sustituye el botón interior por el tablero o la pantalla de tu equipo.

```dart
import 'package:flutter/material.dart';
import 'package:lengua_materna_base/lengua_materna_base.dart';

Future<Ronda?> abrirActividad(BuildContext context) {
  return Navigator.of(context).push<Ronda>(
    MaterialPageRoute(
      builder: (context) => PantallaActividad(
        reto: const Reto(
          titulo: 'Mi juego',
          consigna: 'Encuentra la palabra SOL.',
          audioConsigna: 'assets/audio/consigna.mp3',
          pista: 'Busca primero una letra S.',
        ),
        construirJuego: (context, informarIntento, jugando) {
          return FilledButton(
            onPressed: () => informarIntento(ResultadoIntento.retoCompletado),
            child: const Text('Encontré SOL'),
          );
        },
      ),
    ),
  );
}
```

Si tu tablero tiene temporizador o animaciones, usa `jugando` para detenerlos cuando se pausa o acaba el reto. Tu juego decide qué pasó y lo comunica con `informarIntento`.

| Lo que ocurrió en tu juego | Lo que envías | Lo que hace la base |
| --- | --- | --- |
| El niño eligió dos tarjetas diferentes | `ResultadoIntento.reintento` | Muestra una pista y reproduce un sonido suave. El niño sigue jugando sin perder puntos ni vidas. |
| El niño encontró una pareja y todavía quedan más | `ResultadoIntento.avance` | Celebra el acierto y deja el tablero abierto. |
| El niño encontró todas las parejas o palabras | `ResultadoIntento.retoCompletado` | Celebra el acierto y muestra **Continuar**. |

Al pulsar **Continuar**, recibes la `Ronda` con sus `intentos`, `pistasMostradas` y `tiempoActivo`. Tu juego puede abrir el siguiente nivel o regresar a su menú. Si el niño sale antes de terminar, el resultado de la pantalla es `null`. Los intentos y el tiempo se guardan en memoria.

## Dónde está cada parte

| Carpeta | Qué contiene |
| --- | --- |
| `lib/models/` y `lib/state/` | La consigna y el registro de la ronda. |
| `lib/services/` | El reproductor de voz y de sonidos. |
| `lib/screens/` | La pantalla compartida de actividad. |
| `example/` | El juego de preguntas de demostración, con una consigna de voz sintética en español. |
