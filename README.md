# El Taller de Letras Jurásico

**Todo el salón trabaja en la misma app.** Cada equipo hace una actividad, como un memorama, una sopa de letras o un juego de preguntas. Al juntar el trabajo en GitHub, cada actividad aparece como un botón en el mismo menú.

```text
Inicio → Carga de recursos → Menú del Taller
                              ├─ Botón del equipo A → Actividad A
                              ├─ Botón del equipo B → Actividad B
                              └─ Botón del equipo C → Actividad C
```

## Guía de uso para equipos

Sigan estos pasos para que su actividad aparezca en el menú compartido.

### 1. Empiecen desde el proyecto compartido

Trabajen en el repositorio `KiroDemon/lengua-materna-base`. Cada equipo crea una rama desde `main` y guarda su actividad en un archivo propio, por ejemplo `lib/actividades/equipo_m.dart`. Si no existe `lib/actividades/`, créenla. Desde la raíz pueden probar la app con `flutter pub get` y `flutter run -d windows`.

### 2. Pongan sus audios en las carpetas

| Archivo | Dónde va |
| --- | --- |
| Audio de la instrucción | `assets/audio/indicaciones/` |
| Audio de una pista | `assets/audio/pistas/` |
| Grabaciones de reintento, acierto o victoria | `assets/audio/reintentos/`, `aciertos/` o `victorias/` dentro de `assets/audio/` |
| Otras frases, efectos y música | `assets/audio/eventos/`, `sfx/` o `music/` dentro de `assets/audio/` |
| Sprites del guía, fondos, botones u objetos | `assets/images/characters/`, `background/`, `ui/buttons/`, `items/` u `obstaculos/` dentro de `assets/images/` |

Usen nombres que identifiquen a su equipo, como `equipo_m_consigna.mp3`. Esas carpetas ya están declaradas en el `pubspec.yaml` compartido. Si crean una subcarpeta, agréguenla también ahí.

**Así declaran el audio en Dart.** Guarden el archivo y escriban la ruta completa en el reto.

```dart
audioConsigna: 'assets/audio/indicaciones/equipo_m_consigna.mp3',
audioPista: 'assets/audio/pistas/equipo_m_pista.mp3',
```

### 3. Importen la base y elijan el guía

Esta línea les da acceso al reto, al botón del menú, a las piezas de la pantalla y al control de la actividad.

```dart
import 'package:lengua_materna_base/lengua_materna_base.dart';
```

Al crear el botón, pongan `personaje: PersonajeJurasico.raptor`. Pueden cambiar `raptor` por `triceratops`, `pteranodon`, `espinosaurio`, `cuidadora`, `rex` o `parasaurolophus`. El personaje elegido ya trae su pose normal, su pose hablando y sus voces de reintento, acierto y victoria.

Al tocar `BotonTallerJurasico`, se abre la actividad y **la barra se dibuja siempre arriba**, con el título, silencio, pausa y salida. En `construirActividad` reciben `actividad` para avisar qué pasó y `piezas` para dibujar lo que quieran en el tablero.

### 4. Digan cuándo acertó, necesita reintentar o ganó

Pongan estas llamadas donde su código revisa la jugada. Ustedes deciden qué condición cuenta como victoria.

| Lo que pasó | Línea que llaman |
| --- | --- |
| La respuesta fue incorrecta y puede intentar otra vez | `actividad.error();` |
| Encontró una pareja o palabra y aún quedan más | `actividad.acierto();` |
| Encontró la última pareja o cumplió la condición del reto | `actividad.ganar();` |
| Llegó al punto donde quieren dar una pista | `actividad.pista();` |
| Quieren volver a escuchar la instrucción | `actividad.escucharConsigna();` |

`actividad.error()` registra el intento y da un mensaje amable. El niño sigue jugando sin perder vidas ni puntos. Si quieren su propia frase, pasen ambos datos en la llamada.

```dart
actividad.error(
  mensaje: '¡Prueba con otra tarjeta!',
  audio: 'assets/audio/reintentos/equipo_m_otro_intento.mp3',
);
```

Con `actividad.pista()` sale la pista que pusieron en el reto. Para una pista de una jugada específica utilicen `actividad.pista(texto: 'Busca la M.', audio: 'assets/audio/pistas/equipo_m_busca_m.mp3')`. También pueden pasar solo el texto.

### 5. Acomoden las piezas a su gusto

Pongan estas líneas dentro de su tablero, en el orden o la posición que quieran. Los botones que ya vienen listos se pueden usar directamente en un `Row`, `Column` o `Stack`.

| Qué quieren poner | Línea que dibuja la pieza |
| --- | --- |
| Sprite del guía | `piezas.sprite(ancho: 85, alto: 100)` |
| Texto de la instrucción | `piezas.consigna(estilo: const TextStyle(fontSize: 20))` |
| Botón para repetir instrucción | `piezas.botonAudio(tamano: 48)` |
| Botón para pedir o repetir pista | `piezas.botonPista(tamano: 48)` |
| Texto de la pista | `piezas.pista()` |
| Mensaje de error, acierto o victoria | `piezas.respuesta()` |
| Botón para volver al menú al ganar | `piezas.botonContinuar(tamano: 48)` |

Para colocar el sprite en una esquina, por ejemplo, dentro de un `Stack` pongan `Positioned(top: 8, right: 8, child: piezas.sprite(ancho: 85, alto: 100))`. Si tienen sus propios sprites, pasen a `piezas.sprite()` un `personaje: SpriteGuia(normal: 'ruta_normal.png', hablando: 'ruta_hablando.png')` con las rutas completas de sus dos imágenes. Para colores compartidos pueden usar `ColoresTaller.principal` y `ColoresTaller.crema`.

**Animación opcional.** Con `piezas.pista(animar: true, visible: actividad.jugando)`, la pista aparece con un fundido y se oculta al terminar. Pueden usar su propia condición en `visible:` tanto para la pista como para `piezas.respuesta(animar: true, visible: mostrarMensaje)`. Los textos duran hasta que el equipo los oculta o cambia la situación que controla su visibilidad.

### 6. Copien un ejemplo completo y agreguen su botón

Guarden este ejemplo en `lib/actividades/equipo_m.dart`. Usa audios que ya existen para que puedan probarlo de inmediato. Después cambien las rutas, el guía y la condición de victoria por los de su actividad.

```dart
import 'package:flutter/material.dart';
import 'package:lengua_materna_base/lengua_materna_base.dart';

const botonEquipoM = BotonTallerJurasico(
  etiqueta: 'Palabras del equipo M',
  arte: TemaJurasico(),
  personaje: PersonajeJurasico.raptor,
  reto: Reto(
    titulo: 'Palabras con M',
    consigna: '¿Qué palabra empieza con M?',
    audioConsigna: 'assets/audio/indicaciones/palabras_con_m.mp3',
    pista: 'Escucha cómo empieza mano.',
    audioPista: 'assets/audio/pistas/escucha_el_inicio.mp3',
  ),
  construirActividad: construirEquipoM,
);

Widget construirEquipoM(
  BuildContext context,
  ControlActividad actividad,
  ComponentesActividad piezas,
) {
  void revisarRespuesta(String palabra) {
    if (palabra == 'Mesa') {
      actividad.ganar();
    } else {
      actividad.error();
    }
  }

  return ListView(
    padding: const EdgeInsets.all(16),
    children: [
      Center(child: piezas.sprite(ancho: 85, alto: 100)),
      piezas.consigna(estilo: const TextStyle(fontSize: 20)),
      Wrap(
        alignment: WrapAlignment.center,
        children: [
          piezas.botonAudio(tamano: 48),
          piezas.botonPista(tamano: 48),
        ],
      ),
      FilledButton(
        onPressed: actividad.jugando ? () => revisarRespuesta('Gato') : null,
        child: const Text('Gato'),
      ),
      FilledButton(
        onPressed: actividad.jugando ? () => revisarRespuesta('Mesa') : null,
        child: const Text('Mesa'),
      ),
      piezas.pista(animar: true, visible: actividad.jugando),
      piezas.respuesta(animar: true),
      if (actividad.ronda.completada) Center(child: piezas.botonContinuar()),
    ],
  );
}
```

En `lib/screens/inicio_ejemplo.dart`, agreguen arriba `import '../actividades/equipo_m.dart';`. Luego, **la línea que agrega la actividad al menú es `botonEquipoM,`**. Pónganla dentro de `juegos: [ ... ]`, junto a los botones que ya están. Repitan esos dos pasos por cada equipo.

Cuando terminen, suban su rama y abran un *pull request* hacia `main`. Si dos equipos tocaron la lista del menú, al juntar las ramas conserven los imports y los botones de ambos. Prueben en Windows que el menú abra cada actividad y que la instrucción, la pista, el reintento y la victoria funcionen.

## Créditos

Sprite de saurópodo de [Twemoji](https://github.com/jdecked/twemoji), de Twitter, Inc. y colaboradores, con licencia [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Se conserva como `assets/images/characters/dinosaurio_muestra.png`. Las demás ilustraciones jurásicas se crearon con ImageGen. DynaPuff y Rajdhani Bold incluyen sus licencias SIL OFL en `assets/fonts/`.
