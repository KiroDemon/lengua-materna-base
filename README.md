# Base de Lengua Materna

Tú haces tu juego. La base pone la pantalla de actividad, la voz del dinosaurio, el botón para repetir, la pausa y los mensajes de ayuda. Sirve para una sopa de letras, un memorama, preguntas u otro juego de Lengua Materna.

## Probar el ejemplo

Abre PowerShell en la carpeta del proyecto y ejecuta:

```text
flutter pub get
flutter run -d windows
```

Entra en **Jugar ejemplo**. La consigna se reproduce al abrir el reto. Usa **Repetir consigna** para volver a oírla o el icono de bocina para **Silenciar audio**. Luego elige **Gato** para escuchar el reintento, toca **Escuchar pista** y después elige **Mesa** para oír la victoria. Prueba **Pausar actividad** mientras se escucha la voz. **Continuar** regresa a la pantalla de inicio del ejemplo.

La aplicación de Windows abre en una ventana vertical y se puede redimensionar. El mismo ejemplo está diseñado para un celular en vertical. Conecta un Android con depuración USB o abre un emulador y ejecuta `flutter run` desde la raíz del proyecto. En Chrome puedes probar el espacio de un teléfono con la vista de dispositivos.

## Empezar un juego con la plantilla

Si tu equipo empieza de cero, clonen este repositorio y trabajen desde su raíz. La aplicación inicia en `lib/main.dart` y abre el ejemplo de Lengua Materna con el kit jurásico. Usen esta estructura:

```text
ProyectoFinal/
├── assets/
│   ├── audio/
│   │   ├── indicaciones/   Consignas de los retos
│   │   ├── reintentos/     Frases que animan a volver a intentar
│   │   ├── pistas/         Ayudas grabadas para resolver el reto
│   │   ├── victorias/      Frases para celebrar que terminó el reto
│   │   ├── eventos/        Bienvenidas y frases que activa el juego
│   │   └── sfx/            Toques, botones y otros efectos sin voz
│   ├── images/
│   │   ├── background/    Fondos
│   │   ├── characters/    Dinosaurios y guías
│   │   ├── items/         Huellas y objetos del juego
│   │   └── ui/            Botones, burbujas, huevos, estrellas y contador
│   └── fonts/             Tipografías y licencias
└── lib/
    └── main.dart   Código inicial del juego
```

Todas estas carpetas ya están registradas en `pubspec.yaml`. Agreguen ahí sus archivos y pasen la ruta desde Dart. Si hacen subcarpetas, registren cada subcarpeta una vez. Si ya tienen su propio juego, hagan el registro en el `pubspec.yaml` de ese juego. [Cómo Flutter incluye los archivos de la app](https://docs.flutter.dev/ui/assets/assets-and-images#specifying-assets).

```yaml
flutter:
  assets:
    - assets/audio/indicaciones/
    - assets/audio/reintentos/
    - assets/audio/pistas/
    - assets/audio/victorias/
    - assets/audio/eventos/
    - assets/audio/sfx/
    - assets/images/background/
    - assets/images/characters/
    - assets/images/items/
    - assets/images/ui/
```

## Usar el diseño jurásico en otro juego

Al usar la base como dependencia, crea `const arte = TemaJurasico(paquete: 'lengua_materna_base');` y pasa `temaJurasico: arte` a `PantallaActividad`. Así se muestran el fondo, el dinosaurio y los botones del kit. En un proyecto que tenga los PNG en sus propias carpetas, puedes usar `const TemaJurasico()`. El widget `OpcionHuevo` agrega letras o palabras sobre cada huevo. Para usar la misma tipografía, pasa `fuente: arte.fuente` a `temaLenguaMaterna()`.

## Cambiar el dinosaurio, la voz y los colores

- En `Reto`, usen `audioConsigna: 'assets/audio/indicaciones/raptor_consigna.mp3'` para el botón **Escuchar consigna**.
- En `PantallaActividad`, usen `dinosaurio: Image.asset('assets/images/characters/raptor.png')` para una imagen fija. Pueden pasar su propio widget si su dinosaurio ya está animado.
- En `MaterialApp`, usen `theme: temaLenguaMaterna()` para los colores de la base. Pueden pasar `principal`, `secundario` o `fondo` para personalizarlos.

### Elegir qué dice el dinosaurio en cada reto

Guarden todas las frases que necesiten en sus carpetas. Cada `Reto` elige qué archivos usar:

```dart
const reto = Reto(
  titulo: 'Palabras con M',
  consigna: '¿Qué palabra empieza con M?',
  pista: 'Escucha cómo empieza mano.',
  audioConsigna: 'assets/audio/indicaciones/palabras_con_m.mp3',
  audioPista: 'assets/audio/pistas/escucha_el_inicio.mp3',
  audioReintento: 'assets/audio/reintentos/escucha_como_empieza.mp3',
  audioVictoria: 'assets/audio/victorias/reto_completado.mp3',
);
```

Usen `audioPista` para grabar la ayuda. La primera vez que el niño toca **Ver pista** se muestra el texto y se reproduce el audio. Después puede usar **Escuchar pista** para repetirlo. Al equivocarse se muestra la pista escrita y suena el reintento. El niño puede escuchar la pista grabada con su propio botón.

`audioReintento` y `audioVictoria` son opcionales. Si los omiten, se escucha la frase de reintento o el sonido de acierto del servicio. `audioVictoria` se usa cuando el equipo informa que se completó el reto. Un acierto parcial, como encontrar una pareja, usa el sonido de acierto.

### Reproducir y silenciar el audio

La consigna se reproduce al abrir la actividad. Pueden pasar `reproducirConsignaAlEntrar: false` a `PantallaActividad` para empezar con el botón **Escuchar consigna**. Si un navegador bloquea la reproducción automática, el niño puede iniciar el audio con ese botón.

El botón de bocina silencia toda la actividad y detiene la grabación actual. El niño puede seguir usando las consignas y las pistas escritas. Si pasan el mismo `ServicioAudio` a varias actividades consecutivas, el silencio se conserva al cambiar de reto y también se aplica a las frases que el juego reproduzca con ese servicio.

### Hacer que el dinosaurio hable durante el juego

Creen un `ServicioAudio` por pantalla o juego y reutilicen esa instancia. Por ejemplo, cuando el niño encuentre una letra pueden ejecutar `reproducirLinea` con la grabación que quieran.

```dart
final audio = ServicioAudio(
  audioReintento: 'assets/audio/reintentos/raptor_reintento.mp3',
);

// Dentro del evento en el que quieres que hable el dinosaurio.
await audio.reproducirLinea('assets/audio/eventos/pareja_encontrada.mp3');

// El mismo método sirve para un efecto sin voz.
await audio.reproducirLinea('assets/audio/sfx/toque.wav');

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

2. Crea un `Reto` con el título, la consigna escrita, una pista y la ruta del audio que grabó tu equipo. Guarda el archivo en tu juego, por ejemplo en `assets/audio/indicaciones/consigna.mp3`. Declara el archivo en el bloque `flutter: assets:` de tu `pubspec.yaml`.
3. Abre `PantallaActividad` y devuelve tu juego desde `construirJuego`. Puedes pasar tu propia imagen con `dinosaurio: Image.asset('assets/images/characters/dinosaurio_guia.png')`. Declara esa imagen en tus assets. La base muestra un dinosaurio de ejemplo si omites la imagen.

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
          audioConsigna: 'assets/audio/indicaciones/consigna.mp3',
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
| `lib/main.dart` | El juego de preguntas de demostración, con una consigna de voz sintética en español. |

## Créditos del ejemplo

Sprite de saurópodo de [Twemoji](https://github.com/jdecked/twemoji), de Twitter, Inc. y colaboradores, con licencia [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Se conserva como `assets/images/characters/dinosaurio_muestra.png`. Las demás ilustraciones jurásicas se crearon con ImageGen. DynaPuff y Rajdhani Bold se incluyen con sus licencias SIL OFL en `assets/fonts/`.
