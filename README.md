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

## Empezar un juego con la plantilla

Si tu equipo empieza de cero, clonen este repositorio y trabajen dentro de `example/`. La app ya carga la base que está en la carpeta superior y tiene el audio y el sprite de muestra. Usen esta estructura:

```text
example/
├── assets/
│   ├── audio/      Grabaciones y efectos del equipo
│   └── sprites/    Imágenes y hojas de sprites del equipo
└── lib/
    └── main.dart   Código inicial del juego
```

Las dos carpetas ya están registradas en `example/pubspec.yaml`. Agreguen ahí sus archivos y pasen la ruta desde Dart. Si hacen subcarpetas, registren cada subcarpeta una vez. Si ya tienen su propio juego, hagan el registro en el `pubspec.yaml` de ese juego. [Cómo Flutter incluye los archivos de la app](https://docs.flutter.dev/ui/assets/assets-and-images#specifying-assets).

```yaml
flutter:
  assets:
    - assets/audio/
    - assets/sprites/
```

## Cambiar el dinosaurio, la voz y los colores

- En `Reto`, usen `audioConsigna: 'assets/audio/raptor_consigna.mp3'` para el botón **Escuchar consigna**.
- En `PantallaActividad`, usen `dinosaurio: Image.asset('assets/sprites/raptor.png')` para una imagen fija. Pueden pasar su propio widget si su dinosaurio ya está animado.
- En `MaterialApp`, usen `theme: temaLenguaMaterna()` para los colores de la base. Pueden pasar `principal`, `secundario` o `fondo` para personalizarlos.

### Hacer que el dinosaurio hable durante el juego

Creen un `ServicioAudio` por pantalla o juego y reutilicen esa instancia. Por ejemplo, cuando el niño encuentre una letra pueden ejecutar `reproducirLinea` con la grabación que quieran.

```dart
final audio = ServicioAudio(
  audioReintento: 'assets/audio/raptor_reintento.mp3',
);

// Dentro del evento en el que quieres que hable el dinosaurio.
await audio.reproducirLinea('assets/audio/raptor_encontraste_la_m.mp3');

// Si controlas el error desde tu propia pantalla.
await audio.reproducirReintento();
```

Con `ServicioAudio()` se usa el mensaje incluido **«¡Vuelve a intentarlo! Tú puedes»** y un sonido suave. También se incluye un sonido de acierto. Pueden cambiarlo mediante `audioAcierto`.

Si usan la pantalla de la base, pásenle la misma instancia con `servicioAudio: audio`. Su juego puede llamar a `reproducirLinea` en cualquier evento. Para un error con pista usen `informarIntento(ResultadoIntento.reintento)`. Esa llamada muestra la pista y reproduce el reintento configurado. La pantalla detiene el audio cuando el niño sale y el equipo puede reutilizarlo. Llamen a `await audio.cerrar()` cuando el juego termine de usar ese reproductor.

## Conectar la base a un juego que ya existe

1. Añade esta dependencia al bloque `dependencies` del `pubspec.yaml` de tu juego y ejecuta `flutter pub get`. Si el repositorio es privado, necesitas acceso en GitHub y Git debe estar conectado con esa cuenta.

   ```yaml
   lengua_materna_base:
     git:
       url: https://github.com/KiroDemon/lengua-materna-base.git
       ref: main
   ```

2. Crea un `Reto` con el título, la consigna escrita, una pista y la ruta del audio que grabó tu equipo. Guarda el archivo en tu juego, por ejemplo en `assets/audio/consigna.mp3`. Declara el archivo en el bloque `flutter: assets:` de tu `pubspec.yaml`.
3. Abre `PantallaActividad` y devuelve tu juego desde `construirJuego`. Puedes pasar tu propia imagen con `dinosaurio: Image.asset('assets/sprites/dinosaurio.png')`. Declara esa imagen en tus assets. La base muestra un dinosaurio de ejemplo si omites la imagen.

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
| El niño eligió dos tarjetas diferentes | `ResultadoIntento.reintento` | Muestra una pista y reproduce el mensaje de reintento. El niño sigue jugando sin perder puntos ni vidas. |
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

## Créditos del ejemplo

Sprite de saurópodo de [Twemoji](https://github.com/jdecked/twemoji), de Twitter, Inc. y colaboradores, con licencia [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). El archivo PNG se usa sin modificaciones.
