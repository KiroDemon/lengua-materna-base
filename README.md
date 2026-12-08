# El Taller de Letras Jurásico — V1

Esta es la V1 integrada de los juegos. Conserva las reglas y vidas que tenía cada actividad originalmente. Los sonidos y las indicaciones se reproducen con el servicio de audio compartido del proyecto.

**Todo el salón trabaja en la misma app.** Esta V1 reúne los juegos recibidos hasta ahora en un solo menú. Cada juego aparece como un botón y conserva sus reglas originales.

```text
Inicio → Carga de recursos → Menú del Taller
                              ├─ Botón del equipo A → Actividad A
                              ├─ Botón del equipo B → Actividad B
                              └─ Botón del equipo C → Actividad C
```

## Guía de uso para equipos

Sigan estos pasos para que su actividad aparezca en el menú compartido.

### 1. Empiecen desde el proyecto compartido

Para bajar esta V1, clonen la rama `v1-original` del repositorio `KiroDemon/lengua-materna-base`. Para abrirla en Windows, desde la raíz del proyecto ejecuten `flutter pub get` y luego `flutter run -d windows`.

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

`actividad.error()` registra el intento y muestra el mensaje amable que indiquen. Esta llamada por sí sola no quita vidas ni puntos; cada juego conserva sus propias reglas. Si quieren su propia frase y audio, pasen ambos datos en la llamada.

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

### 6. Juegos integrados en el menú

Los botones de estos juegos ya están conectados en el menú principal. No agreguen otro botón para esas mismas actividades:

| Equipo | Actividad | Archivo |
| --- | --- | --- |
| Jaime | Señales y pictogramas | `lib/screens/equipo_1.dart` |
| Ana | ¡Vamos a Rimar! | `lib/screens/equipo_2_rimas.dart` |
| Kami | Portadores de texto | `lib/screens/equipo_3.dart` |
| Karen | DinoSílabas | `lib/screens/equipo_silabas.dart` |
| Braulio | Fonemas y vocales | `lib/screens/equipo_5_vocales.dart` |
| Mera | Información en textos | `lib/screens/info_en_textos_minijuego.dart` |
| Joham | Ordena las actividades | `lib/screens/equipo_joham.dart` |
| Alain | Ordena la historia | `lib/screens/equipo_historia.dart` |

Cada actividad se abre desde su botón en el menú y usa la barra común para pausar, silenciar y salir. La cantidad de vidas y las penalizaciones dependen de cómo era originalmente cada juego; no se agregó un sistema de vidas a los juegos que no lo tenían. Para probarlo en Windows, ejecuten `flutter pub get` y luego `flutter run -d windows` desde la raíz del proyecto.

## Créditos

Sprite de saurópodo de [Twemoji](https://github.com/jdecked/twemoji), de Twitter, Inc. y colaboradores, con licencia [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Se conserva como `assets/images/characters/dinosaurio_muestra.png`. Las demás ilustraciones jurásicas se crearon con ImageGen. DynaPuff y Rajdhani Bold incluyen sus licencias SIL OFL en `assets/fonts/`.
