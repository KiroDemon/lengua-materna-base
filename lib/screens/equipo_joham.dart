import 'dart:math';

import 'package:flutter/material.dart';
import 'package:lengua_materna_base/lengua_materna_base.dart';

const Color jungle = Color(0xFF174D3A);
const Color green = Color(0xFF39865A);
const Color lightGreen = Color(0xFFB9DDA5);
const Color cream = Color(0xFFFFF4D9);

String getGameAudio(String gameName) {
  switch (gameName) {
    case 'Lavarse las manos':
      return 'lavar_manos.mp3';

    case 'Lavarse los dientes':
      return 'lavar_dientes.mp3';

    case 'Regar una planta':
      return 'regar_planta.mp3';

    case 'Tender la cama':
      return 'tender_cama.mp3';

    case 'Sacar punta a un lápiz':
      return 'sacar_punta.mp3';

    case 'Preparar un sándwich':
      return 'preparar_sandwich.mp3';

    case 'Cruzar la calle':
      return 'cruzar_calle.mp3';

    case 'Ordenar los útiles escolares':
      return 'ordenar_utiles.mp3';

    default:
      return '';
  }
}

Widget construirActividadJoham(
  BuildContext context,
  ControlActividad actividad,
  ComponentesActividad piezas,
) {
  return HomeScreen(actividad: actividad, audio: piezas.audio);
}

class MiniGame {
  final String name;
  final String emoji;
  final int level;
  final String cover;
  final List<String> steps;
  final List<String> images;

  const MiniGame({
    required this.name,
    required this.emoji,
    required this.level,
    required this.cover,
    required this.steps,
    required this.images,
  });
}

final List<MiniGame> games = [
  MiniGame(
    name: 'Lavarse las manos',
    emoji: '🧼',
    level: 1,
    cover: 'assets/games/joham/images/1.jpeg',
    steps: [
      'Mojarse las manos con agua.',
      'Aplicar jabón y frotar las manos.',
      'Enjuagarse las manos.',
    ],
    images: [
      'assets/games/joham/images/10.jpeg',
      'assets/games/joham/images/11.jpeg',
      'assets/games/joham/images/12.jpeg',
    ],
  ),
  MiniGame(
    name: 'Lavarse los dientes',
    emoji: '🪥',
    level: 1,
    cover: 'assets/games/joham/images/5.jpeg',
    steps: [
      'Mojar el cepillo dental.',
      'Colocar pasta dental en el cepillo.',
      'Cepillarse los dientes.',
    ],
    images: [
      'assets/games/joham/images/13.jpeg',
      'assets/games/joham/images/14.jpeg',
      'assets/games/joham/images/15.jpeg',
    ],
  ),
  MiniGame(
    name: 'Regar una planta',
    emoji: '🪴',
    level: 1,
    cover: 'assets/games/joham/images/9.jpeg',
    steps: ['Tomar la regadera.', 'Llenarla con agua.', 'Regar la planta.'],
    images: [
      'assets/games/joham/images/16.jpeg',
      'assets/games/joham/images/17.jpeg',
      'assets/games/joham/images/18.jpeg',
    ],
  ),
  MiniGame(
    name: 'Tender la cama',
    emoji: '🛏️',
    level: 2,
    cover: 'assets/games/joham/images/19.jpeg',
    steps: [
      'Estirar las sábanas.',
      'Acomodar la almohada.',
      'Extender la cobija.',
    ],
    images: [
      'assets/games/joham/images/19.jpeg',
      'assets/games/joham/images/20.jpeg',
      'assets/games/joham/images/21.jpeg',
    ],
  ),
  MiniGame(
    name: 'Sacar punta a un lápiz',
    emoji: '✏️',
    level: 2,
    cover: 'assets/games/joham/images/22.jpeg',
    steps: [
      'Tomar el lápiz.',
      'Introducirlo en el sacapuntas.',
      'Girar el lápiz hasta obtener la punta.',
    ],
    images: [
      'assets/games/joham/images/22.jpeg',
      'assets/games/joham/images/23.jpeg',
      'assets/games/joham/images/24.jpeg',
    ],
  ),
  MiniGame(
    name: 'Preparar un sándwich',
    emoji: '🥪',
    level: 2,
    cover: 'assets/games/joham/images/25.jpeg',
    steps: [
      'Tomar dos rebanadas de pan.',
      'Colocar los ingredientes sobre una rebanada.',
      'Juntar las dos rebanadas de pan.',
    ],
    images: [
      'assets/games/joham/images/25.jpeg',
      'assets/games/joham/images/26.jpeg',
      'assets/games/joham/images/27.jpeg',
    ],
  ),
  MiniGame(
    name: 'Cruzar la calle',
    emoji: '🚸',
    level: 3,
    cover: 'assets/games/joham/images/30.jpeg',
    steps: [
      'Detenerse en la banqueta.',
      'Mirar a ambos lados y verificar que sea seguro cruzar.',
      'Cruzar por el paso peatonal.',
    ],
    images: [
      'assets/games/joham/images/28.jpeg',
      'assets/games/joham/images/29.jpeg',
      'assets/games/joham/images/30.jpeg',
    ],
  ),
  MiniGame(
    name: 'Ordenar los útiles escolares',
    emoji: '🎒',
    level: 3,
    cover: 'assets/games/joham/images/33.jpeg',
    steps: [
      'Reunir los útiles escolares.',
      'Separarlos y organizarlos por tipo.',
      'Guardarlos en su lugar correspondiente.',
    ],
    images: [
      'assets/games/joham/images/31.jpeg',
      'assets/games/joham/images/32.jpeg',
      'assets/games/joham/images/33.jpeg',
    ],
  ),
];

class JungleBackground extends StatelessWidget {
  final Widget child;
  final String background;

  const JungleBackground({
    super.key,
    required this.child,
    required this.background,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(background, fit: BoxFit.cover),

          Container(color: Colors.white.withValues(alpha: 0.34)),

          child,
        ],
      ),
    );
  }
}

class Guide extends StatelessWidget {
  final String message;

  const Guide({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: lightGreen, width: 3),
        boxShadow: [
          BoxShadow(
            color: jungle.withValues(alpha: 0.15),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 75,
            height: 75,
            decoration: const BoxDecoration(
              color: Color(0xFFFFE5B9),
              shape: BoxShape.circle,
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/games/joham/images/29.jpeg',
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                fontSize: 15,
                color: jungle,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.actividad, required this.audio});

  final ControlActividad actividad;
  final ServicioAudio audio;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: JungleBackground(
        background: 'assets/games/joham/images/fondo 2.png',
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
            child: Column(
              children: [
                const SizedBox(height: 15),

                const Text(
                  'AVENTURA JURÁSICA',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w900,
                    color: jungle,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  '¡Explora, aprende y diviértete!',
                  style: TextStyle(
                    fontSize: 16,
                    color: jungle,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 25),

                const Guide(
                  message:
                      '¡Holaaa, explorador! Soy tu guía. '
                      'Hoy viviremos una aventura en la jungla. '
                      '¿Me ayudas a ordenar algunas actividades?',
                ),

                const SizedBox(height: 25),

                const Text(
                  'ELIGE TU AVENTURA',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                    color: jungle,
                  ),
                ),

                const SizedBox(height: 15),

                _levelCard(
                  context,
                  actividad,
                  audio,
                  1,
                  'Explorador principiante',
                  '¡Comencemos con actividades sencillas!',
                  '🌱',
                  const Color(0xFF80B86B),
                ),

                _levelCard(
                  context,
                  actividad,
                  audio,
                  2,
                  'Explorador intermedio',
                  '¡Ahora necesitamos pensar un poquito más!',
                  '🌳',
                  const Color(0xFF4C956C),
                ),

                _levelCard(
                  context,
                  actividad,
                  audio,
                  3,
                  'Explorador experto',
                  '¡Demuestra todo lo que has aprendido!',
                  '🦖',
                  const Color(0xFF286447),
                ),

                const SizedBox(height: 20),

                const Text(
                  '¡Tu aventura apenas comienza!',
                  style: TextStyle(color: jungle, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _levelCard(
    BuildContext context,
    ControlActividad actividad,
    ServicioAudio audio,
    int level,
    String title,
    String description,
    String emoji,
    Color color,
  ) {
    final levelGames = games.where((game) => game.level == level).toList();

    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: () {
            audio.reproducirLinea(
              'assets/games/joham/audio/elegir_minijuego.mp3',
            );

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => LevelScreen(
                  level: level,
                  actividad: actividad,
                  audio: audio,
                ),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: color, width: 3),
            ),
            child: Row(
              children: [
                Text(emoji, style: const TextStyle(fontSize: 43)),

                const SizedBox(width: 15),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'NIVEL $level',
                        style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.w900,
                          fontSize: 12,
                        ),
                      ),

                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 17,
                          color: jungle,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        description,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),

                      const SizedBox(height: 7),

                      Text(
                        '${levelGames.length} minijuegos disponibles',
                        style: TextStyle(
                          color: color,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const Icon(Icons.arrow_forward_ios_rounded, color: jungle),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LevelScreen extends StatelessWidget {
  final int level;
  final ControlActividad actividad;
  final ServicioAudio audio;

  const LevelScreen({
    super.key,
    required this.level,
    required this.actividad,
    required this.audio,
  });

  @override
  Widget build(BuildContext context) {
    final levelGames = games.where((game) => game.level == level).toList();

    final levelNames = [
      'Explorador principiante',
      'Explorador intermedio',
      'Explorador experto',
    ];

    return Scaffold(
      body: JungleBackground(
        background: 'assets/games/joham/images/fondo1.png',
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(15),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: jungle,
                        size: 30,
                      ),
                    ),

                    Expanded(
                      child: Text(
                        levelNames[level - 1],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: jungle,
                        ),
                      ),
                    ),

                    const SizedBox(width: 40),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Guide(
                  message: level == 1
                      ? '¡Qué bien! Vamos a comenzar con actividades fáciles. ¡Tú puedes!'
                      : level == 2
                      ? '¡Ya eres un gran explorador! Estas actividades necesitan un poquito más de atención.'
                      : '¡Llegaste al nivel experto! Vamos a poner a prueba tus habilidades.',
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'ESCOGE UN MINIJUEGO',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 19,
                  color: jungle,
                ),
              ),

              const SizedBox(height: 10),

              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: levelGames.length,
                  itemBuilder: (context, index) {
                    final game = levelGames[index];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Material(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => GameScreen(
                                  game: game,
                                  actividad: actividad,
                                  audio: audio,
                                ),
                              ),
                            );

                            if (context.mounted) {
                              audio.reproducirLinea(
                                'assets/games/joham/audio/volver_nivel.mp3',
                              );
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: lightGreen, width: 2),
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(14),
                                  child: Image.asset(
                                    game.cover,
                                    width: 85,
                                    height: 85,
                                    fit: BoxFit.cover,
                                  ),
                                ),

                                const SizedBox(width: 13),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        game.name,
                                        style: const TextStyle(
                                          color: jungle,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),

                                      const SizedBox(height: 6),

                                      const Text(
                                        '¡Vamos a jugar!',
                                        style: TextStyle(
                                          color: green,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const Icon(
                                  Icons.play_circle_fill_rounded,
                                  color: green,
                                  size: 32,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class GameScreen extends StatefulWidget {
  final MiniGame game;
  final ControlActividad actividad;
  final ServicioAudio audio;

  const GameScreen({
    super.key,
    required this.game,
    required this.actividad,
    required this.audio,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late List<int> shuffledSteps;

  int currentStep = 0;
  int lives = 2;
  bool completed = false;
  bool returning = false;

  String guideMessage = '';

  @override
  void initState() {
    super.initState();

    shuffledSteps = [0, 1, 2];
    shuffledSteps.shuffle(Random());

    guideMessage =
        '¡Vamos a jugar! Observa las imágenes '
        'y descubre cuál debemos realizar primero.';

    widget.audio.reproducirLinea(
      'assets/games/joham/audio/${getGameAudio(widget.game.name)}',
    );
  }

  void checkAnswer(int selectedStep) {
    if (returning || !widget.actividad.jugando || completed) return;

    if (selectedStep == currentStep) {
      setState(() {
        currentStep++;

        if (currentStep == 3) {
          completed = true;

          guideMessage = '¡¡LO LOGRASTE!! ¡Eres un explorador increíble!';
        } else {
          guideMessage = currentStep == 1
              ? '¡Excelente! Ahora busca cuál es el siguiente paso.'
              : '¡Muy bien! Ya casi terminamos. ¿Cuál es la última acción?';
        }
      });

      if (completed) {
        widget.actividad.ganar(
          mensaje: '¡Completaste los tres pasos!',
          audio: 'assets/games/joham/audio/completado.mp3',
        );
      } else {
        widget.actividad.acierto(
          mensaje: guideMessage,
          audio: 'assets/games/joham/audio/correcto.mp3',
        );
      }
    } else {
      final vidasRestantes = lives - 1;
      final seTerminaron = vidasRestantes == 0;
      setState(() {
        lives = vidasRestantes;
        returning = seTerminaron;
        guideMessage = seTerminaron
            ? 'No te preocupes. Volvamos a explorar; puedes intentarlo otra vez.'
            : '¡Casi! Piensa un poquito más. Todavía tienes una oportunidad.';
      });

      widget.actividad.error(mensaje: guideMessage);
      if (seTerminaron) {
        widget.audio
            .reproducirLineaYEsperar('assets/games/joham/audio/sin_vidas.mp3')
            .then((_) {
              if (mounted) Navigator.pop(context);
            });
      } else {
        widget.audio.reproducirLinea('assets/games/joham/audio/error.mp3');
      }
    }
  }

  Widget livesDisplay() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'VIDAS:',
          style: TextStyle(
            color: jungle,
            fontSize: 15,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(width: 8),
        for (int i = 0; i < 2; i++)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Icon(
              Icons.favorite_rounded,
              size: 25,
              color: i < lives ? Colors.redAccent : Colors.grey.shade400,
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: JungleBackground(
        background: 'assets/games/joham/images/fondo3.png',
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: jungle,
                        size: 30,
                      ),
                    ),

                    Expanded(
                      child: Text(
                        widget.game.name,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: jungle,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),

                    const SizedBox(width: 40),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Guide(message: guideMessage),
              ),

              const SizedBox(height: 8),
              livesDisplay(),

              const SizedBox(height: 15),

              if (!completed) ...[
                Text(
                  'PASO ${currentStep + 1} DE 3',
                  style: const TextStyle(
                    color: jungle,
                    fontWeight: FontWeight.w900,
                    fontSize: 21,
                  ),
                ),

                const SizedBox(height: 12),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Row(
                    children: List.generate(
                      3,
                      (index) => Expanded(
                        child: Container(
                          height: 9,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            color: index < currentStep ? green : Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                const Text(
                  '¿QUÉ HACEMOS PRIMERO?',
                  style: TextStyle(
                    color: jungle,
                    fontWeight: FontWeight.w900,
                    fontSize: 17,
                  ),
                ),

                const SizedBox(height: 10),

                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: shuffledSteps.length,
                    itemBuilder: (context, index) {
                      final stepIndex = shuffledSteps[index];

                      final isDone = stepIndex < currentStep;

                      return Opacity(
                        opacity: isDone ? 0.45 : 1,
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Material(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(20),
                              onTap: isDone
                                  ? null
                                  : () => checkAnswer(stepIndex),
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: lightGreen,
                                    width: 2,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(14),
                                      child: Image.asset(
                                        widget.game.images[stepIndex],
                                        width: 105,
                                        height: 105,
                                        fit: BoxFit.contain,
                                      ),
                                    ),

                                    const SizedBox(width: 12),

                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            widget.game.steps[stepIndex],
                                            style: const TextStyle(
                                              color: jungle,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                            ),
                                          ),

                                          const SizedBox(height: 8),

                                          Text(
                                            isDone
                                                ? '¡COMPLETADO! ✓'
                                                : 'TOCA PARA SELECCIONAR',
                                            style: const TextStyle(
                                              color: green,
                                              fontWeight: FontWeight.w900,
                                              fontSize: 10,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ] else ...[
                const Spacer(),

                const Text('🏆', style: TextStyle(fontSize: 90)),

                const SizedBox(height: 15),

                const Text(
                  '¡MISIÓN COMPLETADA!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: jungle,
                    fontWeight: FontWeight.w900,
                    fontSize: 24,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  '¡Ordenaste correctamente los tres pasos!\n'
                  'Eres un gran explorador.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: jungle,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 25),

                ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.home_rounded),
                  label: const Text('VOLVER A LOS MINIJUEGOS'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 17,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),

                const Spacer(),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
