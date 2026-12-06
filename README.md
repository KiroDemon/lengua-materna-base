# El Taller de Letras Jurásico

Tú haces tu juego. La base pone la pantalla de actividad, la voz del dinosaurio, el botón para repetir, la pausa y los mensajes de ayuda. Sirve para una sopa de letras, un memorama, preguntas u otro juego de Lengua Materna.

## Guía de uso para equipos

1. [Prueben el ejemplo en Windows](#probar-el-ejemplo) para ver el menú, la consigna automática y los controles.
2. [Usen la plantilla](#empezar-un-juego-con-la-plantilla) si van a empezar desde cero o [conecten la base a su juego](#conectar-la-base-a-un-juego-que-ya-existe) si ya tienen un proyecto.
3. Guarden sus fondos, sprites y audios en las carpetas de abajo. En un juego separado, registren sus propios archivos en el `pubspec.yaml` de ese juego. Los recursos que incluye la base ya vienen registrados.
4. Creen un `Reto` con la consigna y la pista. [Agreguen el botón del juego al menú](#poner-el-botón-en-el-menú-principal) y elijan el personaje desde el código.
5. Desde su tablero, llamen a `actividad.error()`, `actividad.acierto()`, `actividad.ganar()` o `actividad.pista()` según lo que pase en el juego. Pueden [acomodar cada pieza](#usar-las-piezas-por-separado) a su tamaño y posición.

## Probar el ejemplo

Abre PowerShell en la carpeta del proyecto y ejecuta:

```text
flutter pub get
flutter run -d windows
```

La pantalla inicial carga los recursos. Cuando aparezca el menú, pulsa **Palabras con M**. La consigna se reproduce al abrir el reto. Usa **Repetir consigna** para volver a oírla o el icono de bocina para **Silenciar audio**. Luego elige **Gato** para escuchar el reintento, toca **Escuchar pista** y después elige **Mesa** para oír la victoria. Prueba **Pausar actividad** mientras se escucha la voz. **Continuar** regresa a la pantalla de inicio del ejemplo.

La aplicación de Windows abre en una ventana vertical y se puede redimensionar. El mismo ejemplo está diseñado para un celular en vertical. Conecta un Android con depuración USB o abre un emulador y ejecuta `flutter run` desde la raíz del proyecto. En Chrome puedes probar el espacio de un teléfono con la vista de dispositivos.

## Empezar un juego con la plantilla

Si tu equipo empieza de cero, clonen este repositorio y trabajen desde su raíz. La aplicación inicia en `lib/main.dart` y abre el ejemplo de Lengua Materna con el kit jurásico. Usen esta estructura:

```text
ProyectoFinal/
├── assets/
│   ├── audio/
│   │   ├── music/         Música de fondo
│   │   ├── indicaciones/  Consignas de los retos
│   │   ├── reintentos/     Frases que animan a volver a intentar
│   │   ├── aciertos/       Frases para celebrar una jugada correcta
│   │   ├── pistas/         Ayudas grabadas para resolver el reto
│   │   ├── victorias/      Frases para celebrar que terminó el reto
│   │   ├── eventos/        Bienvenidas y frases que activa el juego
│   │   └── sfx/            Toques, botones y otros efectos sin voz
│   ├── images/
│   │   ├── background/    Fondos
│   │   ├── characters/    Dinosaurios y guías
│   │   ├── items/         Huellas y objetos del juego
│   │   ├── obstaculos/    Obstáculos y piezas similares
│   │   └── ui/            Logo, burbujas, huevos, estrellas y contador
│   │       └── buttons/   Botones e iconos interactivos
│   └── fonts/             Tipografías y licencias
└── lib/
    ├── main.dart             Entrada de la aplicación
    └── theme/
        └── colores_taller.dart   Paleta compartida
```

Todas las carpetas de `assets/` del árbol ya están registradas en `pubspec.yaml`. Guarden los archivos en su carpeta y pasen la ruta completa desde Dart. Si crean una subcarpeta, agréguenla también al `pubspec.yaml` del proyecto que contiene sus archivos. `music/` y `obstaculos/` incluyen un `.gitkeep` para que aparezcan cuando clonen el repositorio. [Cómo Flutter incluye los archivos de la app](https://docs.flutter.dev/ui/assets/assets-and-images#specifying-assets).

Por ejemplo, guarden `consigna_memo.mp3` en `assets/audio/indicaciones/` y pásenlo en el reto con `audioConsigna: 'assets/audio/indicaciones/consigna_memo.mp3'`. Para un botón propio, guarden `volver.png` en `assets/images/ui/buttons/` y cárguenlo con `Image.asset('assets/images/ui/buttons/volver.png')`.

Si ya copiaron una versión anterior de la plantilla, actualicen las rutas de los botones a `assets/images/ui/buttons/`, la del sonido de acierto a `assets/audio/sfx/acierto.wav` y la del mensaje de reintento a `assets/audio/reintentos/reintento.wav`.

```yaml
flutter:
  assets:
    - assets/audio/music/
    - assets/audio/indicaciones/
    - assets/audio/reintentos/
    - assets/audio/aciertos/
    - assets/audio/pistas/
    - assets/audio/victorias/
    - assets/audio/eventos/
    - assets/audio/sfx/
    - assets/images/background/
    - assets/images/characters/
    - assets/images/items/
    - assets/images/obstaculos/
    - assets/images/ui/
    - assets/images/ui/buttons/
    - assets/fonts/
```

## Usar el diseño jurásico en otro juego

Al usar la base como dependencia, crea `const arte = TemaJurasico(paquete: 'lengua_materna_base');` y pasa `temaJurasico: arte` a `PantallaActividad`. Así se muestran el fondo, el dinosaurio y los botones del kit. En un proyecto que tenga los PNG en sus propias carpetas, puedes usar `const TemaJurasico()`. El widget `OpcionHuevo` agrega letras o palabras sobre cada huevo. Para usar la misma tipografía, pasa `fuente: arte.fuente` a `temaLenguaMaterna()`.

## Poner el botón en el menú principal

Si agregaste el proyecto como dependencia, importa `package:lengua_materna_base/lengua_materna_base.dart`. En el menú de tu juego coloca `LogoTallerJurasico(ancho: 220)` donde quieras mostrar la marca y añade el botón:

```dart
BotonTallerJurasico(
  personaje: PersonajeJurasico.raptor,
  reto: miReto,
  construirActividad: (context, actividad, piezas) => MiTablero(
    actividad: actividad,
    piezas: piezas,
  ),
)
```

Cambia `PersonajeJurasico.raptor` por el personaje que eligió tu equipo. El botón abre la pantalla modular y conecta los dos sprites y las frases grabadas de reintento, acierto y victoria. Al reproducir una voz, la boca alterna entre las dos poses. El equipo aporta la consigna y la pista de su reto. Puede pasar texto y grabación a los métodos de cada evento para personalizar las frases.

En el propio repositorio, el botón recibe `arte: const TemaJurasico()`. Si lo usas como dependencia, el botón y el logo ya buscan sus recursos en el paquete. Para recuperar la ronda al volver al menú, pasa un callback `alCerrar`. El programa elige el guía al configurar cada botón. El menú muestra el logo y un botón por juego.

Si tu aplicación va a mostrar varios juegos, agrupa sus botones con
`MenuTallerJurasico(juegos: [botonDeMemorama, botonDePreguntas])`. Para cargar
los recursos antes de mostrar ese menú, usa `CargaTallerJurasico` y pásale
las imágenes adicionales y la función para precargar los audios. El ejemplo
configura al triceratops en `lib/screens/inicio_ejemplo.dart`.

## Usar las piezas por separado

`PantallaActividad.modular` mantiene arriba el título, la salida, el silencio y la pausa. Dentro de `construirActividad` puedes usar `Stack`, `Row`, `Column` o tu propio tablero. Tú eliges qué piezas aparecen, sus tamaños y su posición.

```dart
const arte = TemaJurasico(paquete: 'lengua_materna_base');

PantallaActividad.modular(
  reto: miReto,
  temaJurasico: arte,
  guia: PersonajeJurasico.raptor.sprite(paquete: arte.paquete),
  construirActividad: (context, actividad, piezas) {
    return Stack(
      children: [
        Positioned(
          top: 12,
          right: 12,
          child: piezas.sprite(ancho: 90, alto: 110),
        ),
        Positioned(
          top: 12,
          left: 12,
          child: piezas.botonAudio(tamano: 44),
        ),
        Positioned(
          left: 12,
          bottom: 16,
          child: piezas.pista(estilo: const TextStyle(fontSize: 14)),
        ),
        Center(
          child: FilledButton(
            onPressed: actividad.jugando
                ? () => actividad.ganar(mensaje: '¡Encontraste la última palabra!')
                : null,
            child: const Text('Completar reto'),
          ),
        ),
        Positioned(
          right: 12,
          bottom: 16,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              piezas.respuesta(),
              if (actividad.ronda.completada) piezas.botonContinuar(),
            ],
          ),
        ),
      ],
    );
  },
)
```

Pasa `actividad` a tu tablero, a un botón o a la función que revisa tus reglas. Estas llamadas sirven desde cualquier evento mientras el reto esté abierto:

| Cuándo | Qué llamas |
| --- | --- |
| Cuando falla una jugada | `actividad.error(mensaje: 'Prueba otra tarjeta.')` |
| Cuando encuentra una pareja y quedan más | `actividad.acierto()` |
| Cuando se cumple la condición que definió tu equipo | `actividad.ganar(audio: 'assets/audio/victorias/terminado.mp3')` |
| Cuando quieres ofrecer ayuda | `actividad.pista(texto: 'Busca la que empieza igual.', audio: 'assets/audio/pistas/mismo_inicio.mp3')` |

La base incluye frases para error, acierto y victoria. Puedes personalizar el texto y elegir la grabación de cada evento. La consigna, la pista y la respuesta se colocan con `piezas.consigna()`, `piezas.pista()` y `piezas.respuesta()`. También puedes leer esos textos y dibujarlos con tu propio widget. En el modo modular, equivocarse reproduce el mensaje de reintento y el juego decide cuándo llamar a la pista.

El catálogo incluye **triceratops, pteranodón, espinosaurio, cuidadora, T. rex, parasaurolophus y raptor**. La pose cambia mientras suena una voz y vuelve a la normal al parar o silenciar el audio. Si el equipo tiene sus dos PNG, pásalos con `SpriteGuia(normal: 'ruta_normal.png', hablando: 'ruta_hablando.png')`. Puedes cambiar el personaje en el propio tablero con `piezas.sprite(personaje: otroSprite)`. En el ejemplo, el guía se define al registrar el botón del juego.

La pantalla lista de la base también se puede usar con `PantallaActividad(construirJuego: ...)`.

## Cambiar el dinosaurio, la voz y los colores

- En `Reto`, usen `audioConsigna: 'assets/audio/indicaciones/raptor_consigna.mp3'` para el botón **Escuchar consigna**.
- En `PantallaActividad`, usen `dinosaurio: Image.asset('assets/images/characters/raptor_normal.png')` para una imagen fija. Pueden pasar su propio widget si su dinosaurio ya está animado.
- En `MaterialApp`, usen `theme: temaLenguaMaterna()` para los colores de la base. Pueden pasar `principal`, `secundario` o `fondo` para personalizarlos. Para usar un color en su propio widget, llamen por ejemplo a `ColoresTaller.principal` o `ColoresTaller.crema` desde la biblioteca de la base. La paleta se define en `lib/theme/colores_taller.dart`.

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

// Para un efecto que no mueve la boca del guía.
await audio.reproducirEfecto('assets/audio/sfx/toque.wav');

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
| `lib/theme/` | La paleta de colores compartida y los estilos. |
| `lib/screens/inicio_ejemplo.dart` | El menú y el juego de preguntas de demostración. |
| `lib/main.dart` | La entrada de la aplicación. |

## Créditos del ejemplo

Sprite de saurópodo de [Twemoji](https://github.com/jdecked/twemoji), de Twitter, Inc. y colaboradores, con licencia [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Se conserva como `assets/images/characters/dinosaurio_muestra.png`. Las demás ilustraciones jurásicas se crearon con ImageGen. DynaPuff y Rajdhani Bold se incluyen con sus licencias SIL OFL en `assets/fonts/`.
